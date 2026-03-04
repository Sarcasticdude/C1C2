// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Tracing implementation internals
#include "verilated_vcd_c.h"
#include "Vtb_top__Syms.h"


void Vtb_top___024root__trace_chg_0_sub_3(Vtb_top___024root* vlSelf, VerilatedVcd::Buffer* bufp) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb_top___024root__trace_chg_0_sub_3\n"); );
    // Init
    uint32_t* const oldp VL_ATTR_UNUSED = bufp->oldp(vlSymsp->__Vm_baseCode + 13228);
    VlWide<3>/*95:0*/ __Vtemp_2;
    VlWide<3>/*95:0*/ __Vtemp_3;
    VlWide<3>/*95:0*/ __Vtemp_4;
    VlWide<3>/*95:0*/ __Vtemp_5;
    VlWide<6>/*191:0*/ __Vtemp_12;
    VlWide<3>/*95:0*/ __Vtemp_13;
    VlWide<3>/*95:0*/ __Vtemp_22;
    VlWide<7>/*223:0*/ __Vtemp_34;
    VlWide<3>/*95:0*/ __Vtemp_39;
    // Body
    bufp->chgQData(oldp+0,(((4U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__forward_rd2_id))
                             ? ((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__forward_rd2_id))
                                 ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__reg_rdata2
                                 : ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__forward_rd2_id))
                                     ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__reg_rdata2
                                     : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_rs2_data))
                             : ((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__forward_rd2_id))
                                 ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__forward_rd2_id))
                                     ? (((QData)((IData)(
                                                         vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU])) 
                                         << 0x25U) 
                                        | (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg__DOT__n_bit_reg[0xeU])) 
                                            << 5U) 
                                           | ((QData)((IData)(
                                                              vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg__DOT__n_bit_reg[0xdU])) 
                                              >> 0x1bU)))
                                     : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__result_mem)
                                 : ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__forward_rd2_id))
                                     ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__alu_result_exe
                                     : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__reg_rdata2)))),64);
    __Vtemp_2[0U] = (IData)((0xfffffffffffffffcULL 
                             & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__tvec));
    __Vtemp_2[1U] = (IData)(((0xfffffffffffffffcULL 
                              & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__tvec) 
                             >> 0x20U));
    __Vtemp_2[2U] = 0U;
    __Vtemp_3[0U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap_cause;
    __Vtemp_3[1U] = 0U;
    __Vtemp_3[2U] = 0U;
    VL_SHIFTL_WWI(65,65,32, __Vtemp_4, __Vtemp_3, 2U);
    VL_ADD_W(3, __Vtemp_5, __Vtemp_2, __Vtemp_4);
    bufp->chgQData(oldp+2,((((QData)((IData)((((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exception_mem)) 
                                               & (1U 
                                                  == 
                                                  (3U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__tvec))))
                                               ? __Vtemp_5[1U]
                                               : (IData)(
                                                         ((0xfffffffffffffffcULL 
                                                           & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__tvec) 
                                                          >> 0x20U))))) 
                             << 0x20U) | (QData)((IData)(
                                                         (((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exception_mem)) 
                                                           & (1U 
                                                              == 
                                                              (3U 
                                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__tvec))))
                                                           ? 
                                                          __Vtemp_5[0U]
                                                           : (IData)(
                                                                     (0xfffffffffffffffcULL 
                                                                      & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__tvec))))))),64);
    bufp->chgQData(oldp+4,((((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg_en_ff)) 
                             & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_en))
                             ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wdata_frw_mem_tmp_ff
                             : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wdata_frw_mem_tmp)),64);
    bufp->chgBit(oldp+6,(((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                           >> 0x17U) & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__illegal_decode) 
                                        | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__illegal_exec)))));
    bufp->chgCData(oldp+7,(((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                             ? 0U : ((0x80000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U])
                                      ? (((2U == (0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                                                     >> 0xcU))) 
                                          | (3U == 
                                             (0x1fU 
                                              & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                                                 >> 0xcU))))
                                          ? 1U : 2U)
                                      : 0U))),2);
    bufp->chgBit(oldp+8,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__TLBPageFault) 
                          & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__ReadNoAmoAccessM))));
    bufp->chgBit(oldp+9,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__TLBPageFault) 
                          & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw))));
    bufp->chgBit(oldp+10,((1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                 [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rs1_rob_id][0xbU] 
                                 >> 0x1cU))));
    bufp->chgBit(oldp+11,((1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                 [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rs2_rob_id][0xbU] 
                                 >> 0x1cU))));
    bufp->chgBit(oldp+12,((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)) 
                           & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PrePageFault) 
                              | ((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                     >> 3U)) | (IData)(
                                                       (4U 
                                                        == 
                                                        (6U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits)))))))));
    bufp->chgBit(oldp+13,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__ITLBMissF_o)) 
                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions) 
                                    | (((3U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__csr_file_inst__priv_lvl)) 
                                        | (0U != (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__L 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))) 
                                       & (~ (IData)(
                                                    (0U 
                                                     != 
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__X 
                                                      & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))))))))));
    bufp->chgBit(oldp+14,((((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4)) 
                           | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)) 
                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PrePageFault) 
                                 | ((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                        >> 3U)) | (IData)(
                                                          (4U 
                                                           == 
                                                           (6U 
                                                            & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))))))))));
    bufp->chgBit(oldp+15,((1U & (((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4) 
                                     >> 3U)) | ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__ITLBMissF_o)) 
                                                & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions) 
                                                   | (((3U 
                                                        != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__csr_file_inst__priv_lvl)) 
                                                       | (0U 
                                                          != 
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__L 
                                                           & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))) 
                                                      & (~ (IData)(
                                                                   (0U 
                                                                    != 
                                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__X 
                                                                     & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch)))))))))));
    __Vtemp_12[0U] = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__inst_if2_uncomp 
                       << 3U) | (((IData)((0U != vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__inst_if2_uncomp)) 
                                  << 2U) | (((((9U 
                                                != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4)) 
                                              | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                                                  & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)) 
                                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PrePageFault) 
                                                    | ((~ 
                                                        ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                         >> 3U)) 
                                                       | (IData)(
                                                                 (4U 
                                                                  == 
                                                                  (6U 
                                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits)))))))) 
                                             << 1U) 
                                            | (1U & 
                                               (((9U 
                                                  != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4) 
                                                    >> 3U)) 
                                                | ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__ITLBMissF_o)) 
                                                   & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions) 
                                                      | (((3U 
                                                           != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__csr_file_inst__priv_lvl)) 
                                                          | (0U 
                                                             != 
                                                             (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__L 
                                                              & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))) 
                                                         & (~ (IData)(
                                                                      (0U 
                                                                       != 
                                                                       (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__X 
                                                                        & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))))))))))));
    __Vtemp_12[1U] = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__inst_if2_uncomp 
                       >> 0x1dU) | ((IData)(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__is_comp_if2)
                                              ? (2ULL 
                                                 + vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2)
                                              : (4ULL 
                                                 + vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2))) 
                                    << 3U));
    __Vtemp_12[2U] = (((IData)(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__is_comp_if2)
                                 ? (2ULL + vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2)
                                 : (4ULL + vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2))) 
                       >> 0x1dU) | ((IData)((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__is_comp_if2)
                                               ? (2ULL 
                                                  + vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2)
                                               : (4ULL 
                                                  + vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2)) 
                                             >> 0x20U)) 
                                    << 3U));
    __Vtemp_12[3U] = (((IData)((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__is_comp_if2)
                                  ? (2ULL + vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2)
                                  : (4ULL + vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2)) 
                                >> 0x20U)) >> 0x1dU) 
                      | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2) 
                         << 3U));
    __Vtemp_12[4U] = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2) 
                       >> 0x1dU) | ((IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2 
                                             >> 0x20U)) 
                                    << 3U));
    __Vtemp_12[5U] = ((IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__corrected_pc_if2 
                               >> 0x20U)) >> 0x1dU);
    bufp->chgWData(oldp+16,(__Vtemp_12),163);
    bufp->chgQData(oldp+22,(((0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__reg_file_inst__raddr1))
                              ? 0ULL : ((0x1eU >= (0x1fU 
                                                   & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__reg_file_inst__raddr1) 
                                                      - (IData)(1U))))
                                         ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__reg_file_inst__DOT__reg_file
                                        [(0x1fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__reg_file_inst__raddr1) 
                                                   - (IData)(1U)))]
                                         : 0ULL))),64);
    bufp->chgBit(oldp+24,((((~ (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rs1_rob_id][0xbU] 
                                >> 0x1cU)) & (4U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__forward_rd1_id))) 
                           | ((~ (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                  [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rs2_rob_id][0xbU] 
                                  >> 0x1cU)) & (4U 
                                                == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__forward_rd2_id))))));
    bufp->chgBit(oldp+25,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__StartWalk) 
                           | ((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                              & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__HPTWFaultM)))));
    bufp->chgBit(oldp+26,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write));
    bufp->chgBit(oldp+27,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PreUpdateDA) 
                           & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__Translate) 
                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__TLBHit) 
                                 & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__TLBPageFault)) 
                                    & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__menvcfg_reg 
                                               >> 0x3dU))))))));
    bufp->chgBit(oldp+28,(((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_en)) 
                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg_en_ff))));
    bufp->chgBit(oldp+29,(((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg_en_ff)) 
                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_en))));
    bufp->chgBit(oldp+30,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_bus_stall_input));
    bufp->chgQData(oldp+31,(((((1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                      >> 5U)) || (1U 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                                     >> 5U))) 
                              || (1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                        >> 6U))) ? 
                             (((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                               << 0x3bU) | (((QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[3U])) 
                                             << 0x1bU) 
                                            | ((QData)((IData)(
                                                               vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[2U])) 
                                               >> 5U)))
                              : ((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__illegal_inst_mem) 
                                   || (1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                             >> 0x12U))) 
                                  || (1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                            >> 0xfU)))
                                  ? (QData)((IData)(
                                                    ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                      << 0x12U) 
                                                     | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                                        >> 0xeU))))
                                  : 0ULL))),64);
    bufp->chgQData(oldp+33,((((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                << 0x2fU) | (((QData)((IData)(
                                                              vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[7U])) 
                                              << 0xfU) 
                                             | ((QData)((IData)(
                                                                vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                                                >> 0x11U))) 
                              & (- (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__alu_to_reg_mem)))) 
                             | (((((QData)((IData)(
                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0x11U])) 
                                   << 0x3dU) | (((QData)((IData)(
                                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0x10U])) 
                                                 << 0x1dU) 
                                                | ((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xfU])) 
                                                   >> 3U))) 
                                 & (- (QData)((IData)(
                                                      (1U 
                                                       & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                          >> 0x1aU)))))) 
                                | (((((QData)((IData)(
                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                                      << 0x2fU) | (
                                                   ((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[9U])) 
                                                    << 0xfU) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                                      >> 0x11U))) 
                                    & (- (QData)((IData)(
                                                         (1U 
                                                          & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                             >> 0x19U)))))) 
                                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_rdata_mem 
                                      & (- (QData)((IData)(
                                                           (1U 
                                                            & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                               >> 0x17U)))))))))),64);
    bufp->chgBit(oldp+35,((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap) 
                            | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap_ret_mem) 
                               | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__branch_hazard))) 
                           | ((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h6ad72675__0) 
                                  | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__pipeline_controller_inst__DOT__load_hazard_) 
                                     | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__mul_hazard) 
                                        | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_stall) 
                                           | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__atomic_unit_stall) 
                                              | ((~ 
                                                  ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap) 
                                                   | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__branch_hazard) 
                                                      | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap_ret_mem)))) 
                                                 & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_stall)))))))) 
                              & (0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__pstate))))));
    bufp->chgBit(oldp+36,(((~ (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mideleg_reg 
                                       >> 5U))) & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__timer_irq))));
    bufp->chgBit(oldp+37,(((IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mideleg_reg 
                                    >> 5U)) & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__timer_irq))));
    bufp->chgBit(oldp+38,((1U & ((0U == (3U & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                >> 9U) 
                                               & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT____VdfgTmp_h7736d12f__0))))))
                                  ? (IData)((0U != 
                                             (6U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__pmachecker__DOT__SelRegions))))
                                  : (1U == (3U & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                   >> 9U) 
                                                  & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT____VdfgTmp_h7736d12f__0))))))))));
    bufp->chgBit(oldp+39,((((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])
                             ? ((0x400000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])
                                 ? (0U != (7U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))
                                 : ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                     >> 1U) | vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))
                             : ((1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                       >> 0x16U)) && 
                                (1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))) 
                           & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__ReadNoAmoAccessM) 
                              & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__is_dcacheable)) 
                                 & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__DTLBMissM)))))));
    bufp->chgBit(oldp+40,((1U & (((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])
                                   ? ((0x400000U & 
                                       vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])
                                       ? (0U != (7U 
                                                 & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))
                                       : ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                           >> 1U) | 
                                          vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))
                                   : ((1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                             >> 0x16U)) 
                                      && (1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))) 
                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw) 
                                    & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__is_dcacheable)) 
                                       & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__DTLBMissM))))))));
    bufp->chgQData(oldp+41,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__TLBHit)
                              ? ((0xffffffffff0000ULL 
                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed 
                                     << 0xcU)) | (QData)((IData)(
                                                                 ((0xf000U 
                                                                   & (((0x800U 
                                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                                        ? 
                                                                       ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                                         << 0x14U) 
                                                                        | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                                           >> 0xcU))
                                                                        : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed)) 
                                                                      << 0xcU)) 
                                                                  | (0xfffU 
                                                                     & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])))))
                              : 0ULL)),56);
    bufp->chgBit(oldp+43,((IData)(((2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw)) 
                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__pmachecker__DOT__PMAAccessFault)))));
    bufp->chgBit(oldp+44,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__pmp__DOT__pmpchecker.__PVT__EnforcePMP) 
                           & (IData)(((2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw)) 
                                      & (~ (IData)(
                                                   (0U 
                                                    != 
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__pmp__DOT__pmpchecker.__PVT__R 
                                                     & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch)))))))));
    bufp->chgBit(oldp+45,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw) 
                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__pmachecker__DOT__PMAAccessFault))));
    bufp->chgBit(oldp+46,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__pmp__DOT__pmpchecker.__PVT__EnforcePMP) 
                           & ((~ (IData)((0U != (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__pmp__DOT__pmpchecker.__PVT__W 
                                                 & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch)))) 
                              & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw)))));
    bufp->chgBit(oldp+47,((1U & ((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])
                                  ? ((0x400000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])
                                      ? (0U != (7U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))
                                      : ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                          >> 1U) | 
                                         vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))
                                  : ((1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                            >> 0x16U)) 
                                     && (1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U]))))));
    bufp->chgCData(oldp+48,((3U & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                    >> 9U) & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT____VdfgTmp_h7736d12f__0)))))),2);
    bufp->chgQData(oldp+49,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__TLBHit)
                              ? ((0xffffffffff0ULL 
                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed) 
                                 | (QData)((IData)(
                                                   (0xfU 
                                                    & ((0x800U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                        ? 
                                                       ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                         << 0x14U) 
                                                        | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                           >> 0xcU))
                                                        : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))))))
                              : 0ULL)),44);
    bufp->chgQData(oldp+51,((0xfffffffffffULL & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__Translate)
                                                  ? 
                                                 ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__TLBHit)
                                                   ? 
                                                  ((0xffffffffff0ULL 
                                                    & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed) 
                                                   | (QData)((IData)(
                                                                     (0xfU 
                                                                      & ((0x800U 
                                                                          & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                                          ? 
                                                                         ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                                           << 0x14U) 
                                                                          | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                                             >> 0xcU))
                                                                          : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))))))
                                                   : 0ULL)
                                                  : 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                   << 0x34U) 
                                                  | (((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                      << 0x14U) 
                                                     | ((QData)((IData)(
                                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                        >> 0xcU)))))),44);
    bufp->chgBit(oldp+53,(((0xffffffffffffffULL == 
                            (0xffffffffffffffULL & 
                             (0x3fffULL | (~ (0x80008000ULL 
                                              ^ vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress))))) 
                           & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess) 
                              & (0xfU >> (3U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                >> 0x16U)))))));
    bufp->chgBit(oldp+54,(((0xffffffffffffffULL == 
                            (0xffffffffffffffULL & 
                             (0x7fffULL | (~ (0x80000000ULL 
                                              ^ vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress))))) 
                           & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw) 
                               >> 1U) & (0xfU >> (3U 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                     >> 0x16U)))))));
    bufp->chgBit(oldp+55,((((3U == vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                             [0x1eU]) & (0U != (0x7ffffffU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEOr__DOT__genblk1__DOT__mid
                                                           [0x1eU] 
                                                           >> 0xaU))))) 
                           | (((2U == vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                [0x1eU]) & (0U != (0x3ffffU 
                                                   & (IData)(
                                                             (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEOr__DOT__genblk1__DOT__mid
                                                              [0x1eU] 
                                                              >> 0xaU))))) 
                              | ((1U == vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                  [0x1eU]) & (0U != 
                                              (0x1ffU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEOr__DOT__genblk1__DOT__mid
                                                          [0x1eU] 
                                                          >> 0xaU)))))))));
    bufp->chgQData(oldp+56,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed),44);
    bufp->chgQData(oldp+58,(((0xffffffffff0ULL & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed) 
                             | (QData)((IData)((0xfU 
                                                & ((0x800U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                    ? 
                                                   ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     << 0x14U) 
                                                    | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                       >> 0xcU))
                                                    : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))))))),44);
    bufp->chgCData(oldp+60,((0xfU & ((0x800U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                      ? ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                          << 0x14U) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0xcU))
                                      : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed)))),4);
    bufp->chgCData(oldp+61,((0xfU & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))),4);
    bufp->chgIData(oldp+62,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__DTLBWriteM)
                              ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines
                              : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Matches)),32);
    bufp->chgBit(oldp+63,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__TLBHit) 
                           | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__DTLBWriteM))));
    bufp->chgBit(oldp+64,((((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                >> 4U)) & (0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__EffectivePrivilegeModeW))) 
                           | ((1U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__EffectivePrivilegeModeW)) 
                              & ((~ (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mstatus_reg 
                                             >> 0x12U))) 
                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                    >> 4U))))));
    bufp->chgBit(oldp+65,((1U & ((~ ((IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__menvcfg_reg 
                                              >> 0x3eU)) 
                                     | (0U == (3U & 
                                               ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                >> 9U))))) 
                                 | (3U == (3U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                 >> 9U)))))));
    bufp->chgBit(oldp+66,((1U & ((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw) 
                                   >> 1U) & ((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                 >> 1U)) 
                                             & ((~ (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mstatus_reg 
                                                            >> 0x13U))) 
                                                | (~ 
                                                   ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                    >> 3U))))) 
                                 | (((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                         >> 2U)) & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw)) 
                                    | (IData)((4U == 
                                               (6U 
                                                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits)))))))));
    bufp->chgBit(oldp+67,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PreUpdateDA));
    bufp->chgBit(oldp+68,((IData)(((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw) 
                                     >> 1U) & (~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                  >> 1U))) 
                                   & ((~ (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mstatus_reg 
                                                  >> 0x13U))) 
                                      | (~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                            >> 3U)))))));
    bufp->chgBit(oldp+69,((1U & ((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                     >> 2U)) & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw)))));
    bufp->chgBit(oldp+70,((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__exe_mem_reg_clr) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_en)) 
                           | ((IData)((0U != (0x300U 
                                              & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[1U]))) 
                              & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__exe_mem_reg_en)))));
    bufp->chgCData(oldp+71,((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_read) 
                              << 1U) | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write))),2);
    bufp->chgCData(oldp+72,(((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                              ? 3U : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_op_mem))),3);
    bufp->chgCData(oldp+73,(((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                              ? 0U : (0x7fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                               >> 7U)))),7);
    bufp->chgBit(oldp+74,((1U & ((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                  ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4) 
                                     >> 5U) : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__LSULoadAccessFaultM)))));
    bufp->chgBit(oldp+75,((1U & ((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                  ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4) 
                                     >> 4U) : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__LSUStoreAmoAccessFaultM)))));
    bufp->chgBit(oldp+76,((1U & ((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                  ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4) 
                                     >> 2U) : ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__TLBPageFault) 
                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__ReadNoAmoAccessM))))));
    bufp->chgBit(oldp+77,((1U & ((9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                  ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4) 
                                     >> 1U) : ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__TLBPageFault) 
                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw))))));
    bufp->chgBit(oldp+78,((((4U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                            & (0U != (0x7ffffffU & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                            >> 0xaU))))) 
                           | (((2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                               & (0U != (0x3ffffU & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                             >> 0xaU))))) 
                              | ((0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                 & (0U != (0x1ffU & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                             >> 0xaU)))))))));
    bufp->chgBit(oldp+79,((((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_bus_stall_input)) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_hccdf6906__0)) 
                           | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__UpdatePTE) 
                              | (9U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__NextWalkerState))))));
    bufp->chgQData(oldp+80,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__UpdatePTE)
                              ? ((0xffffffffffffff00ULL 
                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE) 
                                 | (QData)((IData)(
                                                   (0x40U 
                                                    | ((0x80U 
                                                        & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__SetDirty) 
                                                            | (IData)(
                                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                                       >> 7U))) 
                                                           << 7U)) 
                                                       | (0x3fU 
                                                          & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE)))))))
                              : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_r)),64);
    bufp->chgQData(oldp+82,(((9U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__NextWalkerState))
                              ? 0ULL : ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__UpdatePTE)
                                         ? ((0xffffffffffffff00ULL 
                                             & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE) 
                                            | (QData)((IData)(
                                                              (0x40U 
                                                               | ((0x80U 
                                                                   & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__SetDirty) 
                                                                       | (IData)(
                                                                                (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                                                >> 7U))) 
                                                                      << 7U)) 
                                                                  | (0x3fU 
                                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE)))))))
                                         : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_r))),64);
    bufp->chgBit(oldp+84,(((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__DTLBWriteM) 
                               | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__ITLBWriteF))) 
                           & (9U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))));
    __Vtemp_13[0U] = (IData)((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__UpdatePTE) 
                               | (0xaU == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))
                               ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__HPTWWriteAdr
                               : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__HPTWReadAdr));
    __Vtemp_13[1U] = (IData)(((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__UpdatePTE) 
                                | (0xaU == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))
                                ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__HPTWWriteAdr
                                : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__HPTWReadAdr) 
                              >> 0x20U));
    __Vtemp_13[2U] = 0U;
    bufp->chgWData(oldp+85,(__Vtemp_13),66);
    bufp->chgQData(oldp+88,((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__UpdatePTE) 
                              | (0xaU == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))
                              ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__HPTWWriteAdr
                              : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__HPTWReadAdr)),56);
    bufp->chgCData(oldp+90,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__NextWalkerState),4);
    bufp->chgBit(oldp+91,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_h605e0905__0) 
                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_h99cc5571__0))));
    bufp->chgBit(oldp+92,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_h605e0905__0) 
                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write))));
    bufp->chgBit(oldp+93,(((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__DTLBWalk)) 
                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__LSUAccessFaultM))));
    bufp->chgBit(oldp+94,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_ha8693ddc__0) 
                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_h99cc5571__0))));
    bufp->chgBit(oldp+95,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_ha8693ddc__0) 
                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write))));
    bufp->chgCData(oldp+96,(((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_h605e0905__0) 
                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_h99cc5571__0)) 
                              << 5U) | ((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_h605e0905__0) 
                                          & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write)) 
                                         << 4U) | (
                                                   (((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__DTLBWalk)) 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__LSUAccessFaultM)) 
                                                    << 3U) 
                                                   | ((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_ha8693ddc__0) 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_h99cc5571__0)) 
                                                       << 2U) 
                                                      | ((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____VdfgTmp_ha8693ddc__0) 
                                                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write)) 
                                                          << 1U) 
                                                         | ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__DTLBWalk)) 
                                                            & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__PBMTOrDAUFaultM)))))))),6);
    bufp->chgBit(oldp+97,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n)) 
                                 | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_clr)))));
    bufp->chgSData(oldp+98,((0x1ffU & ((8U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                        ? (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__TranslationVAdr 
                                                   >> 0xcU))
                                        : ((4U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                            ? ((2U 
                                                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                                ? (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__TranslationVAdr 
                                                           >> 0x27U))
                                                : (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__TranslationVAdr 
                                                           >> 0x1eU)))
                                            : ((2U 
                                                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                                ? (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__TranslationVAdr 
                                                           >> 0x15U))
                                                : (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__TranslationVAdr 
                                                           >> 0xcU))))))),9);
    bufp->chgQData(oldp+99,((0xfffffffffffULL & (((6U 
                                                   == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                  | ((7U 
                                                      == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                     | ((9U 
                                                         != 
                                                         (0xfU 
                                                          & (IData)(
                                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                                     >> 0x3cU)))) 
                                                        & ((4U 
                                                            == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                           | (5U 
                                                              == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))))))
                                                  ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg
                                                  : 
                                                 (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                  >> 0xaU)))),44);
    bufp->chgBit(oldp+101,(((~ (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                        >> 2U))) & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write))));
    bufp->chgBit(oldp+102,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__DTLBWalk)
                                   ? (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_read) 
                                       & ((~ (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                      >> 1U))) 
                                          & ((~ (IData)(
                                                        (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mstatus_reg 
                                                         >> 0x13U))) 
                                             | (~ (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                           >> 3U)))))) 
                                      | ((~ (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                     >> 2U))) 
                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write)))
                                   : (~ (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                 >> 3U)))))));
    bufp->chgBit(oldp+103,((1U & ((((~ (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                >> 4U))) 
                                    & (0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode))) 
                                   | ((1U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode)) 
                                      & ((IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                  >> 4U)) 
                                         & ((~ (IData)(
                                                       (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mstatus_reg 
                                                        >> 0x12U))) 
                                            & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__DTLBWalk))))) 
                                  | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__DTLBWalk)
                                       ? (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_read) 
                                           & ((~ (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                          >> 1U))) 
                                              & ((~ (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mstatus_reg 
                                                             >> 0x13U))) 
                                                 | (~ (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                               >> 3U)))))) 
                                          | ((~ (IData)(
                                                        (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                         >> 2U))) 
                                             & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__core_mem_write)))
                                       : (~ (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                     >> 3U)))) 
                                     | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__UpperBitsUnequalD) 
                                        | ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE)) 
                                           | (((4U 
                                                == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                               & (0U 
                                                  != 
                                                  (0x7ffffffU 
                                                   & (IData)(
                                                             (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                              >> 0xaU))))) 
                                              | (((2U 
                                                   == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                  & (0U 
                                                     != 
                                                     (0x3ffffU 
                                                      & (IData)(
                                                                (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                                 >> 0xaU))))) 
                                                 | ((0U 
                                                     == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                    & (0U 
                                                       != 
                                                       (0x1ffU 
                                                        & (IData)(
                                                                  (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                                   >> 0xaU))))))))))))));
    bufp->chgBit(oldp+104,((((~ (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                         >> 4U))) & 
                             (0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode))) 
                            | ((1U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode)) 
                               & ((IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                           >> 4U)) 
                                  & ((~ (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__mstatus_reg 
                                                 >> 0x12U))) 
                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__DTLBWalk)))))));
    bufp->chgBit(oldp+105,(((1U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__NextWalkerState)) 
                            | ((3U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__NextWalkerState)) 
                               | ((5U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__NextWalkerState)) 
                                  | (7U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__NextWalkerState)))))));
    bufp->chgBit(oldp+106,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__UpdatePTE) 
                            | (0xaU == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))));
    bufp->chgQData(oldp+107,(((0xffffffffffffff00ULL 
                               & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE) 
                              | (QData)((IData)((0x40U 
                                                 | ((0x80U 
                                                     & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw__DOT__hptwwrites__DOT__SetDirty) 
                                                         | (IData)(
                                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE 
                                                                    >> 7U))) 
                                                        << 7U)) 
                                                    | (0x3fU 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PTE)))))))),64);
    bufp->chgCData(oldp+109,(((0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__iadu_inst__DOT__state))
                               ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__iadu_inst__DOT__its_a_jump)
                                   ? 0U : ((1U & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                          >> 1U)))
                                            ? ((3U 
                                                != 
                                                (3U 
                                                 & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__inst_if2 
                                                    >> 0x10U)))
                                                ? 0U
                                                : 1U)
                                            : ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.iadu_inst__DOT____VdfgExtracted_hf29198e5__0)
                                                ? (
                                                   (3U 
                                                    != 
                                                    (3U 
                                                     & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__inst_if2 
                                                        >> 0x10U)))
                                                    ? 2U
                                                    : 1U)
                                                : 0U)))
                               : ((1U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__iadu_inst__DOT__state))
                                   ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__iadu_inst__DOT__its_a_jump)
                                       ? 0U : ((3U 
                                                != 
                                                (3U 
                                                 & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__inst_if2 
                                                    >> 0x10U)))
                                                ? 2U
                                                : 1U))
                                   : 0U))),2);
    bufp->chgBit(oldp+110,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__if_id_reg_clr) 
                            | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if2_id_flush_active) 
                               | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg_clr_ff_inst__DOT__n_bit_reg)))));
    bufp->chgBit(oldp+111,(((0U == (3U & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                           >> 9U) & 
                                          (- (IData)(
                                                     ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit))))))) 
                            & (IData)((0U != (6U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions)))))));
    bufp->chgBit(oldp+112,((1U & ((0U == (3U & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                 >> 9U) 
                                                & (- (IData)(
                                                             ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                                                              & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)))))))
                                   ? (IData)((0U != 
                                              (6U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions))))
                                   : (1U == (3U & (
                                                   ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                    >> 9U) 
                                                   & (- (IData)(
                                                                ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                                                                 & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)))))))))));
    bufp->chgBit(oldp+113,(((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                >> 6U)) & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                                           & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit) 
                                              & ((~ 
                                                  (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)) 
                                                   & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PrePageFault) 
                                                      | ((~ 
                                                          ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                           >> 3U)) 
                                                         | (IData)(
                                                                   (4U 
                                                                    == 
                                                                    (6U 
                                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits)))))))) 
                                                 & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__menvcfg_reg 
                                                            >> 0x3dU))))))));
    bufp->chgQData(oldp+114,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)
                               ? ((0xffffffffff0000ULL 
                                   & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed 
                                      << 0xcU)) | (QData)((IData)(
                                                                  ((0xf000U 
                                                                    & (((0x800U 
                                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                                         ? (IData)(
                                                                                (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                                                >> 0xcU))
                                                                         : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed)) 
                                                                       << 0xcU)) 
                                                                   | (0xfffU 
                                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i))))))
                               : 0ULL)),56);
    bufp->chgBit(oldp+116,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions))));
    bufp->chgBit(oldp+117,((((3U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__csr_file_inst__priv_lvl)) 
                             | (0U != (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__L 
                                       & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))) 
                            & (~ (IData)((0U != (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__X 
                                                 & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch)))))));
    bufp->chgCData(oldp+118,((3U & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                     >> 9U) & (- (IData)(
                                                         ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate) 
                                                          & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit))))))),2);
    bufp->chgQData(oldp+119,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)
                               ? ((0xffffffffff0ULL 
                                   & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed) 
                                  | (QData)((IData)(
                                                    (0xfU 
                                                     & ((0x800U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                         ? (IData)(
                                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                                    >> 0xcU))
                                                         : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))))))
                               : 0ULL)),44);
    bufp->chgQData(oldp+121,((0xfffffffffffULL & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__Translate)
                                                   ? 
                                                  ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)
                                                    ? 
                                                   ((0xffffffffff0ULL 
                                                     & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed) 
                                                    | (QData)((IData)(
                                                                      (0xfU 
                                                                       & ((0x800U 
                                                                           & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                                           ? (IData)(
                                                                                (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                                                >> 0xcU))
                                                                           : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))))))
                                                    : 0ULL)
                                                   : 
                                                  (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)))),44);
    bufp->chgSData(oldp+123,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions),12);
    bufp->chgBit(oldp+124,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions) 
                                  >> 2U))));
    bufp->chgBit(oldp+125,((IData)((0U != (6U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__pmachecker__DOT__SelRegions))))));
    bufp->chgBit(oldp+126,((((3U == vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                              [0x1eU]) & (0U != (0x7ffffffU 
                                                 & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEOr__DOT__genblk1__DOT__mid
                                                            [0x1eU] 
                                                            >> 0xaU))))) 
                            | (((2U == vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                 [0x1eU]) & (0U != 
                                             (0x3ffffU 
                                              & (IData)(
                                                        (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEOr__DOT__genblk1__DOT__mid
                                                         [0x1eU] 
                                                         >> 0xaU))))) 
                               | ((1U == vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                   [0x1eU]) & (0U != 
                                               (0x1ffU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEOr__DOT__genblk1__DOT__mid
                                                           [0x1eU] 
                                                           >> 0xaU)))))))));
    bufp->chgQData(oldp+127,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed),44);
    bufp->chgQData(oldp+129,(((0xffffffffff0ULL & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed) 
                              | (QData)((IData)((0xfU 
                                                 & ((0x800U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                     ? (IData)(
                                                               (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                                >> 0xcU))
                                                     : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))))))),44);
    bufp->chgCData(oldp+131,((0xfU & ((0x800U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                       ? (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                  >> 0xcU))
                                       : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed)))),4);
    bufp->chgCData(oldp+132,((0xfU & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))),4);
    bufp->chgIData(oldp+133,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__ITLBWriteF)
                               ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines
                               : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__Matches)),32);
    bufp->chgBit(oldp+134,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit) 
                            | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__ITLBWriteF))));
    bufp->chgBit(oldp+135,((((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                 >> 4U)) & (0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__csr_file_inst__priv_lvl))) 
                            | ((1U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__csr_file_inst__priv_lvl)) 
                               & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                  >> 4U)))));
    bufp->chgBit(oldp+136,((1U & ((~ ((IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__menvcfg_reg 
                                               >> 0x3eU)) 
                                      | (0U == (3U 
                                                & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                   >> 9U))))) 
                                  | (3U == (3U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                  >> 9U)))))));
    bufp->chgBit(oldp+137,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PrePageFault));
    bufp->chgBit(oldp+138,(((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__store_in_progress))) 
                            && ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__load_in_progress) 
                                && ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__lsu_inst__mem_ack_mem_i) 
                                    | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_intercon0__DOT__wb_mux_io__DOT__wbm_err))))));
    bufp->chgBit(oldp+139,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__store_in_progress) 
                            && ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__lsu_inst__mem_ack_mem_i) 
                                | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_intercon0__DOT__wb_mux_io__DOT__wbm_err)))));
    bufp->chgBit(oldp+140,((((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__store_in_progress))) 
                             && ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__load_in_progress) 
                                 && ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__lsu_inst__mem_ack_mem_i) 
                                     | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_intercon0__DOT__wb_mux_io__DOT__wbm_err)))) 
                            | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__st_fwd_hit))));
    bufp->chgBit(oldp+141,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__load_unit_inst__DOT__do_deq));
    bufp->chgBit(oldp+142,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__store_unit_inst__DOT__do_issue));
    bufp->chgQData(oldp+143,(((0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count))
                               ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__mem_wdata_aligned
                               : (((QData)((IData)(
                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2767f0cc__0[2U])) 
                                   << 0x34U) | (((QData)((IData)(
                                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2767f0cc__0[1U])) 
                                                 << 0x14U) 
                                                | ((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2767f0cc__0[0U])) 
                                                   >> 0xcU))))),64);
    bufp->chgCData(oldp+145,((0x1fU & (((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                         << 0x14U) 
                                        | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                           >> 0xcU)) 
                                       & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__mul_inst__valid_i)))))),5);
    bufp->chgBit(oldp+146,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted)
                             ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__VdfgTmp_h83806094__0) 
                                & ((0x1000U <= (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad)) 
                                   & (0x101fU >= (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad))))
                             : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__commit_reg))));
    bufp->chgQData(oldp+147,(((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted)
                               ? (QData)((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellout__debug_top_inst__ar_do_o))
                               : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__commit_data)),64);
    bufp->chgIData(oldp+149,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core.__PVT__addr_hit_way0__Vstatic__tag_data),22);
    bufp->chgIData(oldp+150,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core.__PVT__addr_hit_way1__Vstatic__tag_data),22);
    bufp->chgCData(oldp+151,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__mst_b_readies),3);
    bufp->chgBit(oldp+152,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes))));
    bufp->chgCData(oldp+153,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__mst_r_readies),3);
    bufp->chgBit(oldp+154,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes))));
    bufp->chgBit(oldp+155,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__slv_ar_ready))));
    bufp->chgBit(oldp+156,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_aw_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__slv_aw_ready))));
    bufp->chgCData(oldp+157,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+158,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+159,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+160,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+161,((3U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__Vcellinp__gen_demux__DOT__i_aw_id_counter__pop_i)
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+162,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+163,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+164,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+165,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+166,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+167,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+168,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+169,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+170,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+171,((1U & ((~ (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[2U] 
                                      >> 4U)) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+172,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel));
    bufp->chgCData(oldp+173,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+174,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+175,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+176,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+177,((3U & ((1U & (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[0U] 
                                           & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes)))
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+178,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+179,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+180,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+181,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+182,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+183,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+184,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+185,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+186,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+187,((1U & ((~ vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[0U]) 
                                  & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+188,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel));
    bufp->chgCData(oldp+189,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__mst_b_readies),3);
    bufp->chgBit(oldp+190,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes))));
    bufp->chgCData(oldp+191,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__mst_r_readies),3);
    bufp->chgBit(oldp+192,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes))));
    bufp->chgBit(oldp+193,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__slv_ar_ready))));
    bufp->chgBit(oldp+194,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_aw_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__slv_aw_ready))));
    bufp->chgCData(oldp+195,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+196,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+197,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+198,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+199,((3U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__Vcellinp__gen_demux__DOT__i_aw_id_counter__pop_i)
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+200,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+201,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+202,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+203,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+204,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+205,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+206,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+207,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+208,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+209,((1U & ((~ (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[8U] 
                                      >> 0x1dU)) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+210,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel));
    bufp->chgCData(oldp+211,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+212,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+213,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+214,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+215,((3U & ((1U & ((vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[6U] 
                                            >> 0x19U) 
                                           & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes)))
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+216,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+217,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+218,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+219,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+220,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+221,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+222,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+223,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+224,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+225,((1U & ((~ (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[6U] 
                                      >> 0x19U)) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+226,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel));
    __Vtemp_22[0U] = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes[0U];
    __Vtemp_22[1U] = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes[1U];
    __Vtemp_22[2U] = ((0x80000U & (((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_aw_spill_reg__DOT__gen_spill_reg__DOT__a_full_q)) 
                                    | (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_aw_spill_reg__DOT__gen_spill_reg__DOT__b_full_q))) 
                                   << 0x13U)) | ((0x40000U 
                                                  & (((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__a_full_q)) 
                                                      | (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__b_full_q))) 
                                                     << 0x12U)) 
                                                 | (((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__slv_w_ready) 
                                                     << 0x11U) 
                                                    | ((0x10000U 
                                                        & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes) 
                                                           << 0x10U)) 
                                                       | ((0xfe00U 
                                                           & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes 
                                                              << 9U)) 
                                                          | ((0x100U 
                                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes) 
                                                                 << 8U)) 
                                                             | (0xffU 
                                                                & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes[2U])))))));
    bufp->chgWData(oldp+227,(__Vtemp_22),84);
    bufp->chgCData(oldp+230,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__mst_b_readies),3);
    bufp->chgCData(oldp+231,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__mst_r_readies),3);
    bufp->chgBit(oldp+232,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__slv_ar_ready))));
    bufp->chgBit(oldp+233,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_aw_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__slv_aw_ready))));
    bufp->chgCData(oldp+234,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+235,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+236,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+237,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+238,((3U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__Vcellinp__gen_demux__DOT__i_aw_id_counter__pop_i)
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+239,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+240,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+241,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+242,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+243,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+244,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+245,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+246,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+247,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+248,((1U & ((~ (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[0xfU] 
                                      >> 0x16U)) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+249,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel));
    bufp->chgCData(oldp+250,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+251,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+252,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+253,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+254,((3U & ((1U & ((vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[0xdU] 
                                            >> 0x12U) 
                                           & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes)))
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+255,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+256,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+257,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+258,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+259,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+260,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+261,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+262,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+263,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+264,((1U & ((~ (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[0xdU] 
                                      >> 0x12U)) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+265,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel));
    bufp->chgCData(oldp+266,(((4U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes)) 
                              | ((0xfffffffeU & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                                    << 1U))) 
                                 | (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                          & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                             >> 1U)))))),3);
    bufp->chgCData(oldp+267,(((4U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes)) 
                              | ((0xfffffffeU & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                                    << 1U))) 
                                 | (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                          & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                             >> 1U)))))),3);
    bufp->chgBit(oldp+268,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes))));
    __Vtemp_34[0U] = ((vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[3U] 
                       << 0x1aU) | (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[2U] 
                                    >> 6U));
    __Vtemp_34[1U] = ((vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[4U] 
                       << 0x1aU) | (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[3U] 
                                    >> 6U));
    __Vtemp_34[2U] = (((vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[9U] 
                        << 0xbU) | (0x400U & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[8U] 
                                              >> 0x15U))) 
                      | (0x3ffU & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[4U] 
                                   >> 6U)));
    __Vtemp_34[3U] = ((0x3ffU & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[9U] 
                                 >> 0x15U)) | ((vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xaU] 
                                                << 0xbU) 
                                               | (0x400U 
                                                  & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[9U] 
                                                     >> 0x15U))));
    __Vtemp_34[4U] = (((vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x10U] 
                        << 0x1cU) | (0xff00000U & (
                                                   vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xfU] 
                                                   >> 4U))) 
                      | ((0x3ffU & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xaU] 
                                    >> 0x15U)) | (0xffc00U 
                                                  & ((vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xbU] 
                                                      << 0xbU) 
                                                     | (0x400U 
                                                        & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xaU] 
                                                           >> 0x15U))))));
    __Vtemp_34[5U] = ((0xfffffU & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x10U] 
                                   >> 4U)) | ((vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x11U] 
                                               << 0x1cU) 
                                              | (0xff00000U 
                                                 & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x10U] 
                                                    >> 4U))));
    __Vtemp_34[6U] = ((0xfffffU & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x11U] 
                                   >> 4U)) | (0x3ff00000U 
                                              & ((vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x12U] 
                                                  << 0x1cU) 
                                                 | (0xff00000U 
                                                    & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x11U] 
                                                       >> 4U)))));
    if ((0xddU >= (0xffU & ((IData)(0x4aU) * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o))))) {
        __Vtemp_39[0U] = (((0U == (0x1fU & ((IData)(0x4aU) 
                                            * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o))))
                            ? 0U : (__Vtemp_34[((IData)(1U) 
                                                + (7U 
                                                   & (((IData)(0x4aU) 
                                                       * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)) 
                                                      >> 5U)))] 
                                    << ((IData)(0x20U) 
                                        - (0x1fU & 
                                           ((IData)(0x4aU) 
                                            * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)))))) 
                          | (__Vtemp_34[(7U & (((IData)(0x4aU) 
                                                * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)) 
                                               >> 5U))] 
                             >> (0x1fU & ((IData)(0x4aU) 
                                          * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)))));
        __Vtemp_39[1U] = (((0U == (0x1fU & ((IData)(0x4aU) 
                                            * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o))))
                            ? 0U : (__Vtemp_34[((IData)(2U) 
                                                + (7U 
                                                   & (((IData)(0x4aU) 
                                                       * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)) 
                                                      >> 5U)))] 
                                    << ((IData)(0x20U) 
                                        - (0x1fU & 
                                           ((IData)(0x4aU) 
                                            * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)))))) 
                          | (__Vtemp_34[((IData)(1U) 
                                         + (7U & (((IData)(0x4aU) 
                                                   * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)) 
                                                  >> 5U)))] 
                             >> (0x1fU & ((IData)(0x4aU) 
                                          * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)))));
        __Vtemp_39[2U] = (0x3ffU & (((0U == (0x1fU 
                                             & ((IData)(0x4aU) 
                                                * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o))))
                                      ? 0U : (__Vtemp_34[
                                              ((IData)(3U) 
                                               + (7U 
                                                  & (((IData)(0x4aU) 
                                                      * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)) 
                                                     >> 5U)))] 
                                              << ((IData)(0x20U) 
                                                  - 
                                                  (0x1fU 
                                                   & ((IData)(0x4aU) 
                                                      * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)))))) 
                                    | (__Vtemp_34[((IData)(2U) 
                                                   + 
                                                   (7U 
                                                    & (((IData)(0x4aU) 
                                                        * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o)) 
                                                       >> 5U)))] 
                                       >> (0x1fU & 
                                           ((IData)(0x4aU) 
                                            * (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__Vcellout__gen_mux__DOT__i_w_fifo__data_o))))));
    } else {
        __Vtemp_39[0U] = 0U;
        __Vtemp_39[1U] = 0U;
        __Vtemp_39[2U] = 0U;
    }
    bufp->chgWData(oldp+269,(__Vtemp_39),74);
    bufp->chgBit(oldp+272,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes))));
    bufp->chgBit(oldp+273,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                     >> 1U)))));
    bufp->chgBit(oldp+274,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                     >> 1U)))));
    bufp->chgBit(oldp+275,((((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                             >> 1U) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel))));
    bufp->chgBit(oldp+276,((((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                             >> 1U) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel))));
    bufp->chgBit(oldp+277,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                  >> 2U))));
    bufp->chgBit(oldp+278,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                  >> 2U))));
    bufp->chgCData(oldp+279,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+280,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+281,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+282,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+283,((3U & (((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__ar_ready) 
                                     & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes))
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+284,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+285,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+286,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+287,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+288,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+289,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+290,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+291,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+292,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+293,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__ar_ready)) 
                                  & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+294,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel));
    bufp->chgBit(oldp+295,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__a_fill));
    bufp->chgBit(oldp+296,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__slaves_resp[2U] 
                               >> 0x16U))));
    bufp->chgCData(oldp+297,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+298,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+299,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+300,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+301,((3U & (((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__aw_ready) 
                                     & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes))
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+302,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+303,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+304,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+305,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+306,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+307,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+308,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+309,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+310,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+311,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__aw_ready)) 
                                  & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+312,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__slaves_resp[2U] 
                               >> 0x17U))));
    bufp->chgCData(oldp+313,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_w_fifo__DOT__status_cnt_n),4);
    bufp->chgCData(oldp+314,(((4U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes)) 
                              | ((0xfffffffeU & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                                    << 1U))) 
                                 | (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                          & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                             >> 1U)))))),3);
    bufp->chgCData(oldp+315,(((4U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes)) 
                              | ((0xfffffffeU & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                                    << 1U))) 
                                 | (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                          & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                             >> 1U)))))),3);
    bufp->chgBit(oldp+316,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes))));
    bufp->chgBit(oldp+317,((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes))));
    bufp->chgBit(oldp+318,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                     >> 1U)))));
    bufp->chgBit(oldp+319,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                     >> 1U)))));
    bufp->chgBit(oldp+320,((((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                             >> 1U) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel))));
    bufp->chgBit(oldp+321,((((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                             >> 1U) & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel))));
    bufp->chgBit(oldp+322,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                  >> 2U))));
    bufp->chgBit(oldp+323,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes) 
                                  >> 2U))));
    bufp->chgCData(oldp+324,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+325,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+326,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+327,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+328,((3U & (((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__ar_ready) 
                                     & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes))
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+329,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+330,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+331,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+332,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+333,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+334,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+335,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+336,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+337,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+338,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__ar_ready)) 
                                  & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+339,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel));
    bufp->chgBit(oldp+340,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__a_fill));
    bufp->chgBit(oldp+341,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_ar_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__slaves_resp[5U] 
                               >> 0xeU))));
    bufp->chgCData(oldp+342,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__index_nodes))),2);
    bufp->chgCData(oldp+343,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__index_nodes),6);
    bufp->chgCData(oldp+344,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes),3);
    bufp->chgCData(oldp+345,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes),3);
    bufp->chgCData(oldp+346,((3U & (((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__aw_ready) 
                                     & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes))
                                     ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                         ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                         : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__rr_q)))),2);
    bufp->chgCData(oldp+347,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+348,((3U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes))),2);
    bufp->chgCData(oldp+349,((3U & ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes))
                                     ? (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes)
                                     : (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes)))),2);
    bufp->chgBit(oldp+350,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgBit(oldp+351,((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes)))));
    bufp->chgCData(oldp+352,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+353,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgCData(oldp+354,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes),4);
    bufp->chgCData(oldp+355,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes),8);
    bufp->chgBit(oldp+356,((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__aw_ready)) 
                                  & (IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes)))));
    bufp->chgBit(oldp+357,(((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_aw_spill_reg__DOT__gen_spill_reg__DOT__b_full_q) 
                            & (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__slaves_resp[5U] 
                               >> 0xfU))));
    bufp->chgBit(oldp+358,(((2U >= (3U & (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__slaves_resp[5U] 
                                          >> 0xaU))) 
                            && (1U & (((4U & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0xfU] 
                                              >> 0x14U)) 
                                       | ((2U & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[8U] 
                                                 >> 0x1cU)) 
                                          | (1U & (
                                                   vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[2U] 
                                                   >> 4U)))) 
                                      >> (3U & (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__slaves_resp[5U] 
                                                >> 0xaU)))))));
    bufp->chgBit(oldp+359,(((2U >= (3U & vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__slaves_resp[5U])) 
                            && (1U & (((4U & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0xdU] 
                                              >> 0x10U)) 
                                       | ((2U & (vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[6U] 
                                                 >> 0x18U)) 
                                          | (1U & vlSymsp->TOP__tb_top__DUT.axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0U]))) 
                                      >> (3U & vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__slaves_resp[5U]))))));
    bufp->chgCData(oldp+360,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__gen_mux__DOT__i_w_fifo__DOT__status_cnt_n),4);
    bufp->chgIData(oldp+361,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__addr_hit_way0__Vstatic__tag_data),22);
    bufp->chgIData(oldp+362,(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__addr_hit_way1__Vstatic__tag_data),22);
    bufp->chgBit(oldp+363,(((3U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__csr_file_inst__priv_lvl)) 
                            | (0U != (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__L 
                                      & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch)))));
    bufp->chgBit(oldp+364,((0U != (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__X 
                                   & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))));
    bufp->chgBit(oldp+365,((0U != (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__L 
                                   & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))));
    bufp->chgBit(oldp+366,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__Vcellinp__gen_demux__DOT__i_aw_id_counter__pop_i));
    bufp->chgBit(oldp+367,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes) 
                                  & (vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[0U] 
                                     & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes[0U] 
                                        >> 1U))))));
    bufp->chgBit(oldp+368,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__Vcellinp__gen_demux__DOT__i_aw_id_counter__pop_i));
    bufp->chgBit(oldp+369,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes) 
                                  & ((vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[6U] 
                                      >> 0x19U) & (
                                                   vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes[0U] 
                                                   >> 1U))))));
    bufp->chgBit(oldp+370,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__Vcellinp__gen_demux__DOT__i_aw_id_counter__pop_i));
    bufp->chgBit(oldp+371,((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes) 
                                  & ((vlSymsp->TOP__tb_top__DUT.__PVT__axi_intercon__DOT__masters_req[0xdU] 
                                      >> 0x12U) & (
                                                   vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes[0U] 
                                                   >> 1U))))));
}

void Vtb_top___024root__trace_cleanup(void* voidSelf, VerilatedVcd* /*unused*/) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb_top___024root__trace_cleanup\n"); );
    // Init
    Vtb_top___024root* const __restrict vlSelf VL_ATTR_UNUSED = static_cast<Vtb_top___024root*>(voidSelf);
    IData/*31:0*/ __Vilp;
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    // Body
    vlSymsp->__Vm_activity = false;
    __Vilp = 0U;
    while ((__Vilp <= 0x5cU)) {
        vlSymsp->TOP.__Vm_traceActivity[__Vilp] = 0U;
        __Vilp = ((IData)(1U) + __Vilp);
    }
}
