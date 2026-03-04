// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_tlbcamline__Pz1_K34_S9.h"

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
             >> 0x1fU)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
             | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                >> 0x1fU))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1fU) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1fU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x40000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1eU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1eU) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1eU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x20000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1dU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1dU) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1dU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x10000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1cU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1cU) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1cU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x8000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1bU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1bU) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1bU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x4000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1aU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1aU) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1aU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x2000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x19U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x19U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x19U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x1000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x18U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x18U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x18U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x17U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x17U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x17U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x400000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x16U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x16U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x16U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x200000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x15U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x15U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x15U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x100000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x14U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x14U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x14U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x80000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x13U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x13U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x13U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x40000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x12U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x12U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x12U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x20000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x11U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x11U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x11U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x10000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x10U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x10U) & ((0x1fU 
                                                  & (IData)(
                                                            (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                             >> 0x10U))) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x10U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x8000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xfU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xfU) & ((0x1fU 
                                                 & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                            >> 0x10U))) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xfU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x4000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xeU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xeU) & ((0x1fU 
                                                 & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                            >> 0x10U))) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xeU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x2000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xdU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xdU) & ((0x1fU 
                                                 & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                            >> 0x10U))) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xdU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x1000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xcU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xcU) & ((0x1fU 
                                                 & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                            >> 0x10U))) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xcU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x800U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xbU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xbU) & ((0x1fU 
                                                 & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                            >> 0x10U))) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xbU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x400U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xaU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xaU) & ((0x1fU 
                                                 & (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                            >> 0x10U))) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xaU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x200U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 9U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 9U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 9U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x100U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 8U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 8U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 8U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x80U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 7U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 7U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 7U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x40U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 6U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 6U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 6U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x20U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 5U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 5U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 5U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((0x10U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 4U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 4U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 4U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((8U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 3U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 3U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 3U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((4U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 2U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 2U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 2U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((2U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 1U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 1U) & ((0x1fU 
                                               & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x10U))) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 1U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
    vlSelf->__PVT__PageTypeRead = ((IData)(vlSelf->__PVT__PageType) 
                                   & (- (IData)((IData)(vlSelf->__PVT__Match))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU)));
        }
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush) 
                   | vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__TLBFlush)));
        }
    } else {
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                 >> 0xcU))) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                   & ((0x1fU & (IData)(
                                                       (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                        >> 0x10U))) 
                                      == (0x1fU & (IData)(
                                                          (vlSelf->__PVT__Key 
                                                           >> 4U))))))) 
                            & ((((0x1ffU & (IData)(
                                                   (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                    >> 0x15U))) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & (IData)(
                                                      (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellinp__if1_if2_reg__data_i 
                                                          >> 0x27U))) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
    vlSelf->__PVT__PageTypeRead = ((IData)(vlSelf->__PVT__PageType) 
                                   & (- (IData)((IData)(vlSelf->__PVT__Match))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
             | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                >> 0x1fU))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
             >> 0x1fU)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1fU) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1fU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1eU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x40000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1eU) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1eU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1dU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x20000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1dU) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1dU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1cU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x10000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1cU) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1cU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1bU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x8000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1bU) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1bU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x1aU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x4000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x1aU) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x1aU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x19U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x2000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x19U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x19U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x18U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x1000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x18U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x18U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x17U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x17U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x17U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x16U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x400000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x16U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x16U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x15U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x200000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x15U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x15U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x14U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x100000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x14U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x14U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x13U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x80000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x13U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x13U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x12U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x40000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x12U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x12U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x11U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x20000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x11U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x11U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0x10U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x10000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0x10U) & ((0x1fU 
                                                  & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                     >> 0x10U)) 
                                                 == 
                                                 (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0x10U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xfU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x8000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xfU) & ((0x1fU 
                                                 & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                    >> 0x10U)) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xfU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xeU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x4000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xeU) & ((0x1fU 
                                                 & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                    >> 0x10U)) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xeU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xdU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x2000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xdU) & ((0x1fU 
                                                 & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                    >> 0x10U)) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xdU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xcU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x1000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xcU) & ((0x1fU 
                                                 & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                    >> 0x10U)) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xcU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xbU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x800U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xbU) & ((0x1fU 
                                                 & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                    >> 0x10U)) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xbU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 0xaU)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x400U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 0xaU) & ((0x1fU 
                                                 & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                    >> 0x10U)) 
                                                == 
                                                (0x1fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__Key 
                                                            >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 0xaU)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 9U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x200U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 9U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 9U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 8U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x100U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 8U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 8U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 7U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x80U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 7U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 7U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 6U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x40U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 6U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 6U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 5U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x20U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 5U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 5U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 4U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((0x10U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 4U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 4U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 3U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((8U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 3U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 3U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 2U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((4U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 2U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 2U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
                      >> 1U)))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((2U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                    >> 1U) & ((0x1fU 
                                               & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x10U)) 
                                              == (0x1fU 
                                                  & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs 
                                            >> 1U)) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
    vlSelf->__PVT__PageTypeRead = ((IData)(vlSelf->__PVT__PageType) 
                                   & (- (IData)((IData)(vlSelf->__PVT__Match))));
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET____0\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM) 
                   | vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables))) {
            vlSelf->__PVT__Valid = (1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__sfencevmaM)));
        }
        if ((1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables)) {
            vlSelf->__PVT__PageType = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__PageType;
            vlSelf->__PVT__Key = (((QData)((IData)(
                                                   (0xffffU 
                                                    & (IData)(
                                                              (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                               >> 0x2cU))))) 
                                   << 0x24U) | (0xfffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU))));
        }
    } else {
        vlSelf->__PVT__Valid = 0U;
        vlSelf->__PVT__PageType = 0U;
        vlSelf->__PVT__Key = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET____0(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET____0\n"); );
    // Body
    vlSelf->__PVT__Match = ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                         >> 0xcU)) 
                              == (0x1ffU & (IData)(vlSelf->__PVT__Key))) 
                             | ((0U < (IData)(vlSelf->__PVT__PageType)) 
                                | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_NAPOTs 
                                   & ((0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                >> 0x10U)) 
                                      == (0x1fU & (IData)(
                                                          (vlSelf->__PVT__Key 
                                                           >> 4U))))))) 
                            & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                            >> 0x15U)) 
                                 == (0x1ffU & (IData)(
                                                      (vlSelf->__PVT__Key 
                                                       >> 9U)))) 
                                | (1U < (IData)(vlSelf->__PVT__PageType))) 
                               & ((((0x1ffU & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                << 2U) 
                                               | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[0U] 
                                                  >> 0x1eU))) 
                                    == (0x1ffU & (IData)(
                                                         (vlSelf->__PVT__Key 
                                                          >> 0x12U)))) 
                                   | (2U < (IData)(vlSelf->__PVT__PageType))) 
                                  & ((((0x1ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_addr[1U] 
                                                  >> 7U)) 
                                       == (0x1ffU & (IData)(
                                                            (vlSelf->__PVT__Key 
                                                             >> 0x1bU)))) 
                                      | (8U == (0xfU 
                                                & (IData)(
                                                          (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                           >> 0x3cU))))) 
                                     & ((((0xffffU 
                                           & (IData)(
                                                     (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                      >> 0x2cU))) 
                                          == (0xffffU 
                                              & (IData)(
                                                        (vlSelf->__PVT__Key 
                                                         >> 0x24U)))) 
                                         | vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTE_Gs) 
                                        & (IData)(vlSelf->__PVT__Valid))))));
    vlSelf->__PVT__PageTypeRead = ((IData)(vlSelf->__PVT__PageType) 
                                   & (- (IData)((IData)(vlSelf->__PVT__Match))));
}
