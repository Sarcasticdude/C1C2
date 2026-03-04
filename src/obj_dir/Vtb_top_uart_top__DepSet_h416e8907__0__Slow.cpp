// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_uart_top.h"

extern const VlUnpacked<CData/*7:0*/, 256> Vtb_top__ConstPool__TABLE_hc0dde5b8_0;
extern const VlUnpacked<SData/*9:0*/, 256> Vtb_top__ConstPool__TABLE_h13b579b2_0;
extern const VlUnpacked<CData/*3:0*/, 4> Vtb_top__ConstPool__TABLE_h9e057a56_0;

VL_ATTR_COLD void Vtb_top_uart_top___stl_sequent__TOP__tb_top__DUT__uart16550_0__0(Vtb_top_uart_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+          Vtb_top_uart_top___stl_sequent__TOP__tb_top__DUT__uart16550_0__0\n"); );
    // Init
    CData/*0:0*/ wb_interface__DOT____VdfgTmp_h0129754c__0;
    wb_interface__DOT____VdfgTmp_h0129754c__0 = 0;
    CData/*1:0*/ __Vtableidx2;
    __Vtableidx2 = 0;
    CData/*7:0*/ __Vtableidx3;
    __Vtableidx3 = 0;
    CData/*7:0*/ __Vtableidx5;
    __Vtableidx5 = 0;
    // Body
    if ((0x10U & (IData)(vlSelf->__PVT__regs__DOT__mcr))) {
        vlSelf->regs__DOT____VdfgTmp_h704d72b7__0 = 
            ((0xcU & ((IData)(vlSelf->__PVT__regs__DOT__mcr) 
                      << 2U)) | ((2U & ((IData)(vlSelf->__PVT__regs__DOT__mcr) 
                                        >> 1U)) | (1U 
                                                   & ((IData)(vlSelf->__PVT__regs__DOT__mcr) 
                                                      >> 3U))));
        vlSelf->__PVT__regs__DOT__serial_in = ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                   >> 6U)) 
                                               & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp));
    } else {
        vlSelf->regs__DOT____VdfgTmp_h704d72b7__0 = 0U;
        vlSelf->__PVT__regs__DOT__serial_in = vlSelf->__PVT__regs__DOT__srx_pad;
    }
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1 
        = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top)));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7 
        = (7U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1 
        = (0xfU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16) 
                   - (IData)(1U)));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0 
        = (0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16));
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1 
        = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top)));
    vlSelf->__PVT__regs__DOT__thre_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                           >> 1U) & (IData)(vlSelf->__PVT__regs__DOT__lsr5r));
    vlSelf->__PVT__regs__DOT__ms_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                         >> 3U) & (0U 
                                                   != 
                                                   (0xfU 
                                                    & (IData)(vlSelf->__PVT__regs__DOT__msr))));
    vlSelf->__PVT__regs__DOT__lsr7 = ((0U != (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                              [0U] 
                                              | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                 [1U] 
                                                 | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                    [2U] 
                                                    | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                       [3U] 
                                                       | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                          [4U] 
                                                          | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                             [5U] 
                                                             | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                [6U] 
                                                                | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                   [7U] 
                                                                   | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                      [8U] 
                                                                      | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                         [9U] 
                                                                         | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                            [0xaU] 
                                                                            | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                               [0xbU] 
                                                                               | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                                [0xcU] 
                                                                                | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                                [0xdU] 
                                                                                | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                                [0xeU] 
                                                                                | vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                                [0xfU])))))))))))))))) 
                                      | (IData)(vlSelf->__PVT__regs__DOT__rf_overrun));
    vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram
        [vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom];
    vlSelf->__VdfgTmp_h65700650__0 = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
        [vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom];
    vlSelf->__PVT__regs__DOT__ti_int = ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                        & ((0U == (IData)(vlSelf->__PVT__regs__DOT__counter_t)) 
                                           & (0U != (IData)(vlSelf->__PVT__regs__DOT__rf_count))));
    __Vtableidx3 = vlSelf->__PVT__regs__DOT__lcr;
    vlSelf->__PVT__regs__DOT__block_value = Vtb_top__ConstPool__TABLE_hc0dde5b8_0
        [__Vtableidx3];
    __Vtableidx5 = vlSelf->__PVT__regs__DOT__lcr;
    vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value 
        = Vtb_top__ConstPool__TABLE_h13b579b2_0[__Vtableidx5];
    vlSelf->__PVT__regs__DOT__rls_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                          >> 2U) & 
                                         ((IData)(vlSelf->__PVT__regs__DOT__lsr1r) 
                                          | ((IData)(vlSelf->__PVT__regs__DOT__lsr2r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr3r) 
                                                | (IData)(vlSelf->__PVT__regs__DOT__lsr4r)))));
    vlSelf->__PVT__regs__DOT__rf_push_pulse = ((~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push_q)) 
                                               & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push));
    vlSelf->__PVT__regs__DOT__lsr5 = ((~ (IData)((0U 
                                                  != (IData)(vlSelf->__PVT__regs__DOT__block_cnt)))) 
                                      & (0U == (IData)(vlSelf->__PVT__regs__DOT__tf_count)));
    __Vtableidx2 = vlSelf->__PVT__regs__DOT__fcr;
    vlSelf->__PVT__regs__DOT__trigger_level = Vtb_top__ConstPool__TABLE_h9e057a56_0
        [__Vtableidx2];
    vlSelf->regs__DOT____VdfgTmp_h75460ee5__0 = ((~ 
                                                  ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                   >> 7U)) 
                                                 & (0U 
                                                    == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)));
    vlSelf->__PVT__wb_dat8_o = (0xffU & ((4U & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                          ? ((2U & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                              ? ((1U 
                                                  & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                                  ? (IData)(vlSelf->__PVT__regs__DOT__scratch)
                                                  : (IData)(vlSelf->__PVT__regs__DOT__msr))
                                              : ((1U 
                                                  & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                                  ? 
                                                 (((IData)(vlSelf->__PVT__regs__DOT__lsr7r) 
                                                   << 7U) 
                                                  | (((IData)(vlSelf->__PVT__regs__DOT__lsr6r) 
                                                      << 6U) 
                                                     | (((IData)(vlSelf->__PVT__regs__DOT__lsr5r) 
                                                         << 5U) 
                                                        | (((IData)(vlSelf->__PVT__regs__DOT__lsr4r) 
                                                            << 4U) 
                                                           | (((IData)(vlSelf->__PVT__regs__DOT__lsr3r) 
                                                               << 3U) 
                                                              | (((IData)(vlSelf->__PVT__regs__DOT__lsr2r) 
                                                                  << 2U) 
                                                                 | (((IData)(vlSelf->__PVT__regs__DOT__lsr1r) 
                                                                     << 1U) 
                                                                    | (IData)(vlSelf->__PVT__regs__DOT__lsr0r))))))))
                                                  : 0U))
                                          : ((2U & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                              ? ((1U 
                                                  & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                                  ? (IData)(vlSelf->__PVT__regs__DOT__lcr)
                                                  : 
                                                 (0xc0U 
                                                  | (IData)(vlSelf->__PVT__regs__DOT__iir)))
                                              : ((1U 
                                                  & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                                  ? 
                                                 ((0x80U 
                                                   & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                                   ? 
                                                  ((IData)(vlSelf->__PVT__regs__DOT__dl) 
                                                   >> 8U)
                                                   : (IData)(vlSelf->__PVT__regs__DOT__ier))
                                                  : 
                                                 ((0x80U 
                                                   & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                                   ? (IData)(vlSelf->__PVT__regs__DOT__dl)
                                                   : 
                                                  vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram
                                                  [vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom])))));
    wb_interface__DOT____VdfgTmp_h0129754c__0 = ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_stb_is) 
                                                 & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_cyc_is) 
                                                    & (IData)(vlSelf->__PVT__wb_interface__DOT__wre)));
    vlSelf->__PVT__regs__DOT__lsr0 = ((0U == (IData)(vlSelf->__PVT__regs__DOT__rf_count)) 
                                      & (IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse));
    vlSelf->__PVT__regs__DOT__lsr6 = ((IData)(vlSelf->__PVT__regs__DOT__lsr5) 
                                      & (0U == (IData)(vlSelf->__PVT__regs__DOT__tstate)));
    vlSelf->__PVT__regs__DOT__rda_int = ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                         & ((IData)(vlSelf->__PVT__regs__DOT__rf_count) 
                                            >= (IData)(vlSelf->__PVT__regs__DOT__trigger_level)));
    vlSelf->__PVT__we_o = ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_we_is) 
                           & (IData)(wb_interface__DOT____VdfgTmp_h0129754c__0));
    vlSelf->__PVT__re_o = ((~ (IData)(vlSelf->__PVT__wb_interface__DOT__wb_we_is)) 
                           & (IData)(wb_interface__DOT____VdfgTmp_h0129754c__0));
    vlSelf->__PVT__regs__DOT__fifo_write = ((IData)(vlSelf->__PVT__we_o) 
                                            & (IData)(vlSelf->regs__DOT____VdfgTmp_h75460ee5__0));
    vlSelf->__PVT__regs__DOT__fifo_read = ((IData)(vlSelf->__PVT__re_o) 
                                           & (IData)(vlSelf->regs__DOT____VdfgTmp_h75460ee5__0));
    vlSelf->__PVT__regs__DOT__msr_read = ((IData)(vlSelf->__PVT__re_o) 
                                          & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                 >> 7U)) 
                                             & (6U 
                                                == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
    vlSelf->__PVT__regs__DOT__iir_read = ((IData)(vlSelf->__PVT__re_o) 
                                          & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                 >> 7U)) 
                                             & (2U 
                                                == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
    vlSelf->__PVT__regs__DOT__lsr_mask_condition = 
        ((IData)(vlSelf->__PVT__re_o) & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                             >> 7U)) 
                                         & (5U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
    vlSelf->__PVT__regs__DOT__lsr_mask = ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask_d)) 
                                          & (IData)(vlSelf->__PVT__regs__DOT__lsr_mask_condition));
}

VL_ATTR_COLD void Vtb_top_uart_top___stl_sequent__TOP__tb_top__DUT__uart16550_1__0(Vtb_top_uart_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+          Vtb_top_uart_top___stl_sequent__TOP__tb_top__DUT__uart16550_1__0\n"); );
    // Init
    CData/*0:0*/ wb_interface__DOT____VdfgTmp_h0129754c__0;
    wb_interface__DOT____VdfgTmp_h0129754c__0 = 0;
    CData/*1:0*/ __Vtableidx7;
    __Vtableidx7 = 0;
    CData/*7:0*/ __Vtableidx8;
    __Vtableidx8 = 0;
    CData/*7:0*/ __Vtableidx10;
    __Vtableidx10 = 0;
    // Body
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1 
        = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top)));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7 
        = (7U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1 
        = (0xfU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16) 
                   - (IData)(1U)));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0 
        = (0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16));
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1 
        = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top)));
    vlSelf->__PVT__regs__DOT__thre_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                           >> 1U) & (IData)(vlSelf->__PVT__regs__DOT__lsr5r));
    vlSelf->__PVT__regs__DOT__ms_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                         >> 3U) & (0U 
                                                   != 
                                                   (0xfU 
                                                    & (IData)(vlSelf->__PVT__regs__DOT__msr))));
    vlSelf->__PVT__regs__DOT__lsr7 = ((0U != (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                              [0U] 
                                              | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                 [1U] 
                                                 | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                    [2U] 
                                                    | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                       [3U] 
                                                       | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                          [4U] 
                                                          | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                             [5U] 
                                                             | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                [6U] 
                                                                | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                   [7U] 
                                                                   | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                      [8U] 
                                                                      | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                         [9U] 
                                                                         | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                            [0xaU] 
                                                                            | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                               [0xbU] 
                                                                               | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                                [0xcU] 
                                                                                | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                                [0xdU] 
                                                                                | (vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                                [0xeU] 
                                                                                | vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
                                                                                [0xfU])))))))))))))))) 
                                      | (IData)(vlSelf->__PVT__regs__DOT__rf_overrun));
    vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram
        [vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom];
    vlSelf->__VdfgTmp_h65700650__0 = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
        [vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom];
    vlSelf->__PVT__regs__DOT__ti_int = ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                        & ((0U == (IData)(vlSelf->__PVT__regs__DOT__counter_t)) 
                                           & (0U != (IData)(vlSelf->__PVT__regs__DOT__rf_count))));
    __Vtableidx8 = vlSelf->__PVT__regs__DOT__lcr;
    vlSelf->__PVT__regs__DOT__block_value = Vtb_top__ConstPool__TABLE_hc0dde5b8_0
        [__Vtableidx8];
    __Vtableidx10 = vlSelf->__PVT__regs__DOT__lcr;
    vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value 
        = Vtb_top__ConstPool__TABLE_h13b579b2_0[__Vtableidx10];
    vlSelf->__PVT__regs__DOT__rls_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                          >> 2U) & 
                                         ((IData)(vlSelf->__PVT__regs__DOT__lsr1r) 
                                          | ((IData)(vlSelf->__PVT__regs__DOT__lsr2r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr3r) 
                                                | (IData)(vlSelf->__PVT__regs__DOT__lsr4r)))));
    vlSelf->__PVT__regs__DOT__rf_push_pulse = ((~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push_q)) 
                                               & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push));
    vlSelf->__PVT__regs__DOT__lsr5 = ((~ (IData)((0U 
                                                  != (IData)(vlSelf->__PVT__regs__DOT__block_cnt)))) 
                                      & (0U == (IData)(vlSelf->__PVT__regs__DOT__tf_count)));
    __Vtableidx7 = vlSelf->__PVT__regs__DOT__fcr;
    vlSelf->__PVT__regs__DOT__trigger_level = Vtb_top__ConstPool__TABLE_h9e057a56_0
        [__Vtableidx7];
    vlSelf->regs__DOT____VdfgTmp_h75460ee5__0 = ((~ 
                                                  ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                   >> 7U)) 
                                                 & (0U 
                                                    == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)));
    vlSelf->__PVT__wb_dat8_o = (0xffU & ((4U & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                          ? ((2U & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                              ? ((1U 
                                                  & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                                  ? (IData)(vlSelf->__PVT__regs__DOT__scratch)
                                                  : (IData)(vlSelf->__PVT__regs__DOT__msr))
                                              : ((1U 
                                                  & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                                  ? 
                                                 (((IData)(vlSelf->__PVT__regs__DOT__lsr7r) 
                                                   << 7U) 
                                                  | (((IData)(vlSelf->__PVT__regs__DOT__lsr6r) 
                                                      << 6U) 
                                                     | (((IData)(vlSelf->__PVT__regs__DOT__lsr5r) 
                                                         << 5U) 
                                                        | (((IData)(vlSelf->__PVT__regs__DOT__lsr4r) 
                                                            << 4U) 
                                                           | (((IData)(vlSelf->__PVT__regs__DOT__lsr3r) 
                                                               << 3U) 
                                                              | (((IData)(vlSelf->__PVT__regs__DOT__lsr2r) 
                                                                  << 2U) 
                                                                 | (((IData)(vlSelf->__PVT__regs__DOT__lsr1r) 
                                                                     << 1U) 
                                                                    | (IData)(vlSelf->__PVT__regs__DOT__lsr0r))))))))
                                                  : 0U))
                                          : ((2U & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                              ? ((1U 
                                                  & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                                  ? (IData)(vlSelf->__PVT__regs__DOT__lcr)
                                                  : 
                                                 (0xc0U 
                                                  | (IData)(vlSelf->__PVT__regs__DOT__iir)))
                                              : ((1U 
                                                  & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))
                                                  ? 
                                                 ((0x80U 
                                                   & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                                   ? 
                                                  ((IData)(vlSelf->__PVT__regs__DOT__dl) 
                                                   >> 8U)
                                                   : (IData)(vlSelf->__PVT__regs__DOT__ier))
                                                  : 
                                                 ((0x80U 
                                                   & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                                   ? (IData)(vlSelf->__PVT__regs__DOT__dl)
                                                   : 
                                                  vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram
                                                  [vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom])))));
    vlSelf->__PVT__regs__DOT__serial_out = ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                >> 6U)) 
                                            & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp));
    if ((0x10U & (IData)(vlSelf->__PVT__regs__DOT__mcr))) {
        vlSelf->regs__DOT____VdfgTmp_h704d72b7__0 = 
            ((0xcU & ((IData)(vlSelf->__PVT__regs__DOT__mcr) 
                      << 2U)) | ((2U & ((IData)(vlSelf->__PVT__regs__DOT__mcr) 
                                        >> 1U)) | (1U 
                                                   & ((IData)(vlSelf->__PVT__regs__DOT__mcr) 
                                                      >> 3U))));
        vlSelf->__PVT__regs__DOT__serial_in = vlSelf->__PVT__regs__DOT__serial_out;
    } else {
        vlSelf->regs__DOT____VdfgTmp_h704d72b7__0 = 0U;
        vlSelf->__PVT__regs__DOT__serial_in = vlSelf->__PVT__regs__DOT__srx_pad;
    }
    wb_interface__DOT____VdfgTmp_h0129754c__0 = ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_stb_is) 
                                                 & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_cyc_is) 
                                                    & (IData)(vlSelf->__PVT__wb_interface__DOT__wre)));
    vlSelf->__PVT__regs__DOT__lsr0 = ((0U == (IData)(vlSelf->__PVT__regs__DOT__rf_count)) 
                                      & (IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse));
    vlSelf->__PVT__regs__DOT__lsr6 = ((IData)(vlSelf->__PVT__regs__DOT__lsr5) 
                                      & (0U == (IData)(vlSelf->__PVT__regs__DOT__tstate)));
    vlSelf->__PVT__regs__DOT__rda_int = ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                         & ((IData)(vlSelf->__PVT__regs__DOT__rf_count) 
                                            >= (IData)(vlSelf->__PVT__regs__DOT__trigger_level)));
    vlSelf->__PVT__we_o = ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_we_is) 
                           & (IData)(wb_interface__DOT____VdfgTmp_h0129754c__0));
    vlSelf->__PVT__re_o = ((~ (IData)(vlSelf->__PVT__wb_interface__DOT__wb_we_is)) 
                           & (IData)(wb_interface__DOT____VdfgTmp_h0129754c__0));
    vlSelf->__PVT__regs__DOT__fifo_write = ((IData)(vlSelf->__PVT__we_o) 
                                            & (IData)(vlSelf->regs__DOT____VdfgTmp_h75460ee5__0));
    vlSelf->__PVT__regs__DOT__fifo_read = ((IData)(vlSelf->__PVT__re_o) 
                                           & (IData)(vlSelf->regs__DOT____VdfgTmp_h75460ee5__0));
    vlSelf->__PVT__regs__DOT__msr_read = ((IData)(vlSelf->__PVT__re_o) 
                                          & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                 >> 7U)) 
                                             & (6U 
                                                == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
    vlSelf->__PVT__regs__DOT__iir_read = ((IData)(vlSelf->__PVT__re_o) 
                                          & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                 >> 7U)) 
                                             & (2U 
                                                == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
    vlSelf->__PVT__regs__DOT__lsr_mask_condition = 
        ((IData)(vlSelf->__PVT__re_o) & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                             >> 7U)) 
                                         & (5U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
    vlSelf->__PVT__regs__DOT__lsr_mask = ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask_d)) 
                                          & (IData)(vlSelf->__PVT__regs__DOT__lsr_mask_condition));
}

VL_ATTR_COLD void Vtb_top_uart_top___ctor_var_reset(Vtb_top_uart_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+          Vtb_top_uart_top___ctor_var_reset\n"); );
    // Body
    vlSelf->__PVT__wb_clk_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_rst_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_adr_i = VL_RAND_RESET_I(3);
    vlSelf->__PVT__wb_dat_i = VL_RAND_RESET_I(8);
    vlSelf->__PVT__wb_dat_o = VL_RAND_RESET_I(8);
    vlSelf->__PVT__wb_we_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_stb_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_cyc_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_ack_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__int_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__stx_pad_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__srx_pad_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__rts_pad_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__cts_pad_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__dtr_pad_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__dsr_pad_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__ri_pad_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__dcd_pad_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_dat8_o = VL_RAND_RESET_I(8);
    vlSelf->__PVT__we_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__re_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_interface__DOT__wb_dat_is = VL_RAND_RESET_I(8);
    vlSelf->__PVT__wb_interface__DOT__wb_adr_is = VL_RAND_RESET_I(3);
    vlSelf->__PVT__wb_interface__DOT__wb_we_is = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_interface__DOT__wb_cyc_is = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_interface__DOT__wb_stb_is = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_interface__DOT__wre = VL_RAND_RESET_I(1);
    vlSelf->__PVT__wb_interface__DOT__wbstate = VL_RAND_RESET_I(2);
    vlSelf->__PVT__regs__DOT__enable = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__srx_pad = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__ier = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__iir = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__fcr = VL_RAND_RESET_I(2);
    vlSelf->__PVT__regs__DOT__mcr = VL_RAND_RESET_I(5);
    vlSelf->__PVT__regs__DOT__lcr = VL_RAND_RESET_I(8);
    vlSelf->__PVT__regs__DOT__msr = VL_RAND_RESET_I(8);
    vlSelf->__PVT__regs__DOT__dl = VL_RAND_RESET_I(16);
    vlSelf->__PVT__regs__DOT__scratch = VL_RAND_RESET_I(8);
    vlSelf->__PVT__regs__DOT__start_dlc = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr_mask_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__msi_reset = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__dlc = VL_RAND_RESET_I(16);
    vlSelf->__PVT__regs__DOT__trigger_level = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__rx_reset = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__tx_reset = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr0 = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr5 = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr6 = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr7 = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr0r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr1r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr2r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr3r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr4r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr5r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr6r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr7r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr_mask = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rls_int = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rda_int = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__ti_int = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__thre_int = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__ms_int = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__tf_push = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rf_pop = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rf_overrun = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rf_push_pulse = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rf_count = VL_RAND_RESET_I(5);
    vlSelf->__PVT__regs__DOT__tf_count = VL_RAND_RESET_I(5);
    vlSelf->__PVT__regs__DOT__tstate = VL_RAND_RESET_I(3);
    vlSelf->__PVT__regs__DOT__counter_t = VL_RAND_RESET_I(10);
    vlSelf->__PVT__regs__DOT__block_cnt = VL_RAND_RESET_I(8);
    vlSelf->__PVT__regs__DOT__block_value = VL_RAND_RESET_I(8);
    vlSelf->__PVT__regs__DOT__serial_out = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__serial_in = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr_mask_condition = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__iir_read = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__msr_read = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__fifo_read = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__fifo_write = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__delayed_modem_signals = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__lsr0_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr1_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr2_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr3_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr4_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr5_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr6_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__lsr7_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rls_int_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__thre_int_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__ms_int_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__ti_int_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rda_int_d = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rls_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__rda_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__thre_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__ms_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__ti_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->regs__DOT____VdfgTmp_h75460ee5__0 = 0;
    vlSelf->regs__DOT____VdfgTmp_h704d72b7__0 = 0;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__counter = VL_RAND_RESET_I(5);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter = VL_RAND_RESET_I(3);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out = VL_RAND_RESET_I(7);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out = VL_RAND_RESET_I(8);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__overrun = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1 = VL_RAND_RESET_I(4);
    for (int __Vi0 = 0; __Vi0 < 16; ++__Vi0) {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[__Vi0] = VL_RAND_RESET_I(8);
    }
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__unnamedblk1__DOT__i = VL_RAND_RESET_I(32);
    vlSelf->__PVT__regs__DOT__i_uart_sync_flops__DOT__flop_0 = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rstate = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter = VL_RAND_RESET_I(3);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rshift = VL_RAND_RESET_I(8);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b = VL_RAND_RESET_I(8);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in = VL_RAND_RESET_I(11);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7 = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0 = VL_RAND_RESET_I(1);
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1 = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value = VL_RAND_RESET_I(10);
    for (int __Vi0 = 0; __Vi0 < 16; ++__Vi0) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[__Vi0] = VL_RAND_RESET_I(3);
    }
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom = VL_RAND_RESET_I(4);
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1 = VL_RAND_RESET_I(4);
    for (int __Vi0 = 0; __Vi0 < 16; ++__Vi0) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[__Vi0] = VL_RAND_RESET_I(8);
    }
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__unnamedblk1__DOT__i = VL_RAND_RESET_I(32);
    vlSelf->__VdfgTmp_h65700650__0 = 0;
    vlSelf->__Vdly__regs__DOT__rls_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->__Vdly__regs__DOT__rda_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->__Vdly__regs__DOT__thre_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->__Vdly__regs__DOT__ms_int_pnd = VL_RAND_RESET_I(1);
    vlSelf->__Vdly__regs__DOT__ti_int_pnd = VL_RAND_RESET_I(1);
}
