// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_data_path__Pz1_D1000_I4000.h"

extern const VlUnpacked<CData/*0:0*/, 16> Vtb_top__ConstPool__TABLE_h824d7ecf_0;

VL_ATTR_COLD void Vtb_top_data_path__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__2(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__2\n"); );
    // Init
    CData/*0:0*/ iadu_inst__DOT____VdfgExtracted_h5bf48766__0;
    iadu_inst__DOT____VdfgExtracted_h5bf48766__0 = 0;
    CData/*3:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    VlWide<3>/*95:0*/ __Vtemp_2;
    VlWide<3>/*95:0*/ __Vtemp_3;
    VlWide<3>/*95:0*/ __Vtemp_4;
    VlWide<3>/*95:0*/ __Vtemp_5;
    // Body
    vlSelf->__PVT__hptw_bus_stall_input = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__inport_ack_r)) 
                                                 | (IData)(vlSelf->__PVT__core_req_pending)));
    if ((2U & (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__dummy_ack = ((1U & (~ (IData)(vlSelf->__PVT__state_q))) 
                                    && (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__inport_ack_r));
    } else if ((1U & (~ (IData)(vlSelf->__PVT__state_q)))) {
        if (vlSelf->__PVT__hptw_req_active) {
            vlSelf->__PVT__dummy_ack = 0U;
        }
    }
    vlSelf->__PVT__inst_if2 = ((IData)(vlSelf->__PVT__if_id_reg_en_ff_inst__DOT__n_bit_reg)
                                ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__inst_if
                                : vlSelf->__PVT__if2_reg__DOT__n_bit_reg);
    vlSelf->__Vcellinp__lsu_inst__mem_ack_mem_i = (
                                                   (9U 
                                                    == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                   & (IData)(vlSelf->__PVT__dummy_ack));
    __Vtableidx1 = (((IData)(vlSelf->__PVT__hptw_req_active) 
                     << 3U) | (((IData)(vlSelf->__PVT__dummy_ack) 
                                << 2U) | (IData)(vlSelf->__PVT__state_q)));
    vlSelf->__PVT__hptw_pipeline_stall = Vtb_top__ConstPool__TABLE_h824d7ecf_0
        [__Vtableidx1];
    iadu_inst__DOT____VdfgExtracted_h5bf48766__0 = 
        ((~ (IData)(vlSelf->__PVT__iadu_inst__DOT__its_a_jump)) 
         & (3U != (3U & (vlSelf->__PVT__inst_if2 >> 0x10U))));
    vlSelf->__PVT__iadu_inst__DOT__decomp_in = (0xffffU 
                                                & vlSelf->__PVT__inst_if2);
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
