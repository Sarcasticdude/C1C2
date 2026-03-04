// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_uart_top.h"

extern const VlUnpacked<CData/*0:0*/, 32> Vtb_top__ConstPool__TABLE_h041249c8_0;
extern const VlUnpacked<CData/*2:0*/, 32> Vtb_top__ConstPool__TABLE_h23f0b570_0;
extern const VlUnpacked<CData/*1:0*/, 32> Vtb_top__ConstPool__TABLE_h5cb59d4a_0;
extern const VlUnpacked<CData/*0:0*/, 32> Vtb_top__ConstPool__TABLE_h93faaf49_0;
extern const VlUnpacked<CData/*3:0*/, 64> Vtb_top__ConstPool__TABLE_h8baa9fa4_0;
extern const VlUnpacked<CData/*3:0*/, 4> Vtb_top__ConstPool__TABLE_h9e057a56_0;
extern const VlUnpacked<CData/*7:0*/, 256> Vtb_top__ConstPool__TABLE_hc0dde5b8_0;
extern const VlUnpacked<SData/*9:0*/, 256> Vtb_top__ConstPool__TABLE_h13b579b2_0;

VL_INLINE_OPT void Vtb_top_uart_top___nba_sequent__TOP__tb_top__DUT__uart16550_0__0(Vtb_top_uart_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+          Vtb_top_uart_top___nba_sequent__TOP__tb_top__DUT__uart16550_0__0\n"); );
    // Init
    CData/*0:0*/ wb_interface__DOT____VdfgTmp_h0129754c__0;
    wb_interface__DOT____VdfgTmp_h0129754c__0 = 0;
    CData/*4:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    CData/*1:0*/ __Vtableidx2;
    __Vtableidx2 = 0;
    CData/*7:0*/ __Vtableidx3;
    __Vtableidx3 = 0;
    CData/*5:0*/ __Vtableidx4;
    __Vtableidx4 = 0;
    CData/*7:0*/ __Vtableidx5;
    __Vtableidx5 = 0;
    CData/*0:0*/ __Vdly__regs__DOT__rf_pop;
    __Vdly__regs__DOT__rf_pop = 0;
    CData/*0:0*/ __Vdly__regs__DOT__msi_reset;
    __Vdly__regs__DOT__msi_reset = 0;
    CData/*7:0*/ __Vdly__regs__DOT__msr;
    __Vdly__regs__DOT__msr = 0;
    CData/*0:0*/ __Vdly__regs__DOT__lsr5r;
    __Vdly__regs__DOT__lsr5r = 0;
    SData/*15:0*/ __Vdly__regs__DOT__dlc;
    __Vdly__regs__DOT__dlc = 0;
    CData/*7:0*/ __Vdly__regs__DOT__block_cnt;
    __Vdly__regs__DOT__block_cnt = 0;
    CData/*2:0*/ __Vdly__regs__DOT__tstate;
    __Vdly__regs__DOT__tstate = 0;
    CData/*4:0*/ __Vdly__regs__DOT__transmitter__DOT__counter;
    __Vdly__regs__DOT__transmitter__DOT__counter = 0;
    CData/*6:0*/ __Vdly__regs__DOT__transmitter__DOT__shift_out;
    __Vdly__regs__DOT__transmitter__DOT__shift_out = 0;
    CData/*0:0*/ __Vdly__regs__DOT__transmitter__DOT__bit_out;
    __Vdly__regs__DOT__transmitter__DOT__bit_out = 0;
    CData/*0:0*/ __Vdly__regs__DOT__transmitter__DOT__parity_xor;
    __Vdly__regs__DOT__transmitter__DOT__parity_xor = 0;
    CData/*2:0*/ __Vdly__regs__DOT__transmitter__DOT__bit_counter;
    __Vdly__regs__DOT__transmitter__DOT__bit_counter = 0;
    CData/*3:0*/ __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
    __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom = 0;
    CData/*4:0*/ __Vdly__regs__DOT__tf_count;
    __Vdly__regs__DOT__tf_count = 0;
    CData/*3:0*/ __Vdly__regs__DOT__receiver__DOT__rstate;
    __Vdly__regs__DOT__receiver__DOT__rstate = 0;
    CData/*2:0*/ __Vdly__regs__DOT__receiver__DOT__rbit_counter;
    __Vdly__regs__DOT__receiver__DOT__rbit_counter = 0;
    CData/*0:0*/ __Vdly__regs__DOT__receiver__DOT__rparity_xor;
    __Vdly__regs__DOT__receiver__DOT__rparity_xor = 0;
    CData/*0:0*/ __Vdly__regs__DOT__receiver__DOT__rframing_error;
    __Vdly__regs__DOT__receiver__DOT__rframing_error = 0;
    CData/*0:0*/ __Vdly__regs__DOT__receiver__DOT__rparity_error;
    __Vdly__regs__DOT__receiver__DOT__rparity_error = 0;
    CData/*0:0*/ __Vdly__regs__DOT__receiver__DOT__rparity;
    __Vdly__regs__DOT__receiver__DOT__rparity = 0;
    CData/*7:0*/ __Vdly__regs__DOT__receiver__DOT__rshift;
    __Vdly__regs__DOT__receiver__DOT__rshift = 0;
    CData/*7:0*/ __Vdly__regs__DOT__receiver__DOT__counter_b;
    __Vdly__regs__DOT__receiver__DOT__counter_b = 0;
    SData/*9:0*/ __Vdly__regs__DOT__counter_t;
    __Vdly__regs__DOT__counter_t = 0;
    CData/*3:0*/ __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
    __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top = 0;
    CData/*3:0*/ __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
    __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom = 0;
    CData/*4:0*/ __Vdly__regs__DOT__rf_count;
    __Vdly__regs__DOT__rf_count = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32;
    __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 0;
    CData/*2:0*/ __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32;
    __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33;
    __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34;
    __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 0;
    CData/*2:0*/ __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34;
    __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0;
    __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16;
    __Vdlyvdim0__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 0;
    CData/*7:0*/ __Vdlyvval__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16;
    __Vdlyvval__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16;
    __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16;
    __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 0;
    CData/*7:0*/ __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16;
    __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 0;
    // Body
    __Vdly__regs__DOT__msi_reset = vlSelf->__PVT__regs__DOT__msi_reset;
    __Vdly__regs__DOT__msr = vlSelf->__PVT__regs__DOT__msr;
    __Vdly__regs__DOT__lsr5r = vlSelf->__PVT__regs__DOT__lsr5r;
    __Vdly__regs__DOT__rf_pop = vlSelf->__PVT__regs__DOT__rf_pop;
    vlSelf->__Vdly__regs__DOT__ms_int_pnd = vlSelf->__PVT__regs__DOT__ms_int_pnd;
    vlSelf->__Vdly__regs__DOT__ti_int_pnd = vlSelf->__PVT__regs__DOT__ti_int_pnd;
    vlSelf->__Vdly__regs__DOT__rls_int_pnd = vlSelf->__PVT__regs__DOT__rls_int_pnd;
    vlSelf->__Vdly__regs__DOT__rda_int_pnd = vlSelf->__PVT__regs__DOT__rda_int_pnd;
    vlSelf->__Vdly__regs__DOT__thre_int_pnd = vlSelf->__PVT__regs__DOT__thre_int_pnd;
    __Vdly__regs__DOT__receiver__DOT__counter_b = vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b;
    __Vdly__regs__DOT__block_cnt = vlSelf->__PVT__regs__DOT__block_cnt;
    __Vdly__regs__DOT__counter_t = vlSelf->__PVT__regs__DOT__counter_t;
    __Vdly__regs__DOT__transmitter__DOT__bit_counter 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter;
    __Vdly__regs__DOT__transmitter__DOT__parity_xor 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor;
    __Vdly__regs__DOT__transmitter__DOT__bit_out = vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out;
    __Vdly__regs__DOT__transmitter__DOT__shift_out 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out;
    __Vdly__regs__DOT__transmitter__DOT__counter = vlSelf->__PVT__regs__DOT__transmitter__DOT__counter;
    __Vdly__regs__DOT__tstate = vlSelf->__PVT__regs__DOT__tstate;
    __Vdly__regs__DOT__receiver__DOT__rshift = vlSelf->__PVT__regs__DOT__receiver__DOT__rshift;
    __Vdly__regs__DOT__receiver__DOT__rparity = vlSelf->__PVT__regs__DOT__receiver__DOT__rparity;
    __Vdly__regs__DOT__receiver__DOT__rparity_error 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error;
    __Vdly__regs__DOT__receiver__DOT__rframing_error 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error;
    __Vdly__regs__DOT__receiver__DOT__rparity_xor = vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor;
    __Vdly__regs__DOT__receiver__DOT__rbit_counter 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter;
    __Vdly__regs__DOT__receiver__DOT__rstate = vlSelf->__PVT__regs__DOT__receiver__DOT__rstate;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 0U;
    __Vdly__regs__DOT__dlc = vlSelf->__PVT__regs__DOT__dlc;
    __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
    __Vdly__regs__DOT__rf_count = vlSelf->__PVT__regs__DOT__rf_count;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 0U;
    __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
    __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
    __Vdly__regs__DOT__tf_count = vlSelf->__PVT__regs__DOT__tf_count;
    __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0 = 0U;
    __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 0U;
    vlSelf->__PVT__regs__DOT__lsr6r = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                       | ((~ (IData)(vlSelf->__PVT__regs__DOT__fifo_write)) 
                                          & ((IData)(vlSelf->__PVT__regs__DOT__lsr6r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr6) 
                                                & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr6_d))))));
    vlSelf->__PVT__regs__DOT__lsr7r = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                       & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                          & ((IData)(vlSelf->__PVT__regs__DOT__lsr7r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr7) 
                                                & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr7_d))))));
    __Vdly__regs__DOT__lsr5r = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                | ((~ (IData)(vlSelf->__PVT__regs__DOT__fifo_write)) 
                                   & ((IData)(vlSelf->__PVT__regs__DOT__lsr5r) 
                                      | ((IData)(vlSelf->__PVT__regs__DOT__lsr5) 
                                         & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr5_d))))));
    vlSelf->__PVT__regs__DOT__lsr4r = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                                & ((IData)(vlSelf->__PVT__regs__DOT__lsr4r) 
                                                   | (((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                                       >> 2U) 
                                                      & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr4_d)))))));
    vlSelf->__PVT__regs__DOT__lsr3r = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                                & ((IData)(vlSelf->__PVT__regs__DOT__lsr3r) 
                                                   | ((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                                      & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr3_d)))))));
    vlSelf->__PVT__regs__DOT__lsr2r = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                                & ((IData)(vlSelf->__PVT__regs__DOT__lsr2r) 
                                                   | (((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                                       >> 1U) 
                                                      & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr2_d)))))));
    vlSelf->__PVT__regs__DOT__lsr0r = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                       & ((~ ((((1U 
                                                 == (IData)(vlSelf->__PVT__regs__DOT__rf_count)) 
                                                & (IData)(vlSelf->__PVT__regs__DOT__rf_pop)) 
                                               & (~ (IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse))) 
                                              | (IData)(vlSelf->__PVT__regs__DOT__rx_reset))) 
                                          & ((IData)(vlSelf->__PVT__regs__DOT__lsr0r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr0) 
                                                & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr0_d))))));
    vlSelf->__Vdly__regs__DOT__ms_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__msr_read)) 
                                                & (((~ (IData)(vlSelf->__PVT__regs__DOT__ms_int_d)) 
                                                    & (IData)(vlSelf->__PVT__regs__DOT__ms_int)) 
                                                   | ((IData)(vlSelf->__PVT__regs__DOT__ms_int_pnd) 
                                                      & ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                                         >> 3U)))));
    vlSelf->__Vdly__regs__DOT__ti_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__fifo_read)) 
                                                & (((~ (IData)(vlSelf->__PVT__regs__DOT__ti_int_d)) 
                                                    & (IData)(vlSelf->__PVT__regs__DOT__ti_int)) 
                                                   | ((IData)(vlSelf->__PVT__regs__DOT__ti_int_pnd) 
                                                      & (IData)(vlSelf->__PVT__regs__DOT__ier)))));
    vlSelf->__Vdly__regs__DOT__rls_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                              & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                                 & (((~ (IData)(vlSelf->__PVT__regs__DOT__rls_int_d)) 
                                                     & (IData)(vlSelf->__PVT__regs__DOT__rls_int)) 
                                                    | ((IData)(vlSelf->__PVT__regs__DOT__rls_int_pnd) 
                                                       & ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                                          >> 2U)))));
    vlSelf->__Vdly__regs__DOT__rda_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                              & ((~ 
                                                  (((IData)(vlSelf->__PVT__regs__DOT__rf_count) 
                                                    == (IData)(vlSelf->__PVT__regs__DOT__trigger_level)) 
                                                   & (IData)(vlSelf->__PVT__regs__DOT__fifo_read))) 
                                                 & (((~ (IData)(vlSelf->__PVT__regs__DOT__rda_int_d)) 
                                                     & (IData)(vlSelf->__PVT__regs__DOT__rda_int)) 
                                                    | ((IData)(vlSelf->__PVT__regs__DOT__rda_int_pnd) 
                                                       & (IData)(vlSelf->__PVT__regs__DOT__ier)))));
    vlSelf->__Vdly__regs__DOT__thre_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                               & ((~ 
                                                   ((IData)(vlSelf->__PVT__regs__DOT__fifo_write) 
                                                    | ((IData)(vlSelf->__PVT__regs__DOT__iir_read) 
                                                       & (2U 
                                                          == (IData)(vlSelf->__PVT__regs__DOT__iir))))) 
                                                  & (((~ (IData)(vlSelf->__PVT__regs__DOT__thre_int_d)) 
                                                      & (IData)(vlSelf->__PVT__regs__DOT__thre_int)) 
                                                     | ((IData)(vlSelf->__PVT__regs__DOT__thre_int_pnd) 
                                                        & ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                                           >> 1U)))));
    vlSelf->__PVT__regs__DOT__lsr1r = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                       & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                          & ((IData)(vlSelf->__PVT__regs__DOT__lsr1r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__rf_overrun) 
                                                & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr1_d))))));
    vlSelf->__PVT__regs__DOT__lsr_mask_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                            & (IData)(vlSelf->__PVT__regs__DOT__lsr_mask_condition));
    vlSelf->__PVT__regs__DOT__srx_pad = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                         || (IData)(vlSelf->__PVT__regs__DOT__i_uart_sync_flops__DOT__flop_0));
    vlSelf->__PVT__wb_interface__DOT__wb_we_is = ((1U 
                                                   & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                                  && (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_m2s_io_we));
    __Vtableidx1 = (((IData)(vlSelf->__PVT__wb_interface__DOT__wb_cyc_is) 
                     << 4U) | (((IData)(vlSelf->__PVT__wb_interface__DOT__wb_stb_is) 
                                << 3U) | (((IData)(vlSelf->__PVT__wb_interface__DOT__wbstate) 
                                           << 1U) | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))));
    vlSelf->__PVT__wb_ack_o = Vtb_top__ConstPool__TABLE_h041249c8_0
        [__Vtableidx1];
    if ((2U & Vtb_top__ConstPool__TABLE_h23f0b570_0
         [__Vtableidx1])) {
        vlSelf->__PVT__wb_interface__DOT__wbstate = 
            Vtb_top__ConstPool__TABLE_h5cb59d4a_0[__Vtableidx1];
    }
    vlSelf->__PVT__wb_interface__DOT__wre = Vtb_top__ConstPool__TABLE_h93faaf49_0
        [__Vtableidx1];
    vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push_q 
        = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
           & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push));
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__unnamedblk1__DOT__i = 0x10U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__unnamedblk1__DOT__i = 0x10U;
        __Vdly__regs__DOT__msi_reset = 1U;
        __Vdly__regs__DOT__msr = 0U;
        vlSelf->__PVT__regs__DOT__msi_reset = __Vdly__regs__DOT__msi_reset;
        vlSelf->__PVT__regs__DOT__msr = __Vdly__regs__DOT__msr;
        __Vdly__regs__DOT__rf_pop = 0U;
        __Vdly__regs__DOT__receiver__DOT__counter_b = 0x9fU;
        __Vdly__regs__DOT__block_cnt = 0U;
        vlSelf->__PVT__regs__DOT__block_cnt = __Vdly__regs__DOT__block_cnt;
        vlSelf->__PVT__regs__DOT__lsr5r = __Vdly__regs__DOT__lsr5r;
        __Vdly__regs__DOT__counter_t = 0x27fU;
        vlSelf->__PVT__regs__DOT__counter_t = __Vdly__regs__DOT__counter_t;
        __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0 = 1U;
    } else {
        if (vlSelf->__PVT__regs__DOT__msi_reset) {
            __Vdly__regs__DOT__msi_reset = 0U;
        } else if (vlSelf->__PVT__regs__DOT__msr_read) {
            __Vdly__regs__DOT__msi_reset = 1U;
        }
        __Vdly__regs__DOT__msr = ((0xf0U & (IData)(__Vdly__regs__DOT__msr)) 
                                  | ((IData)(vlSelf->__PVT__regs__DOT__msi_reset)
                                      ? 0U : (0xfU 
                                              & ((IData)(vlSelf->__PVT__regs__DOT__msr) 
                                                 | (~ (IData)(vlSelf->__PVT__regs__DOT__delayed_modem_signals))))));
        __Vdly__regs__DOT__msr = ((0xfU & (IData)(__Vdly__regs__DOT__msr)) 
                                  | ((0x80U & ((IData)(vlSelf->regs__DOT____VdfgTmp_h704d72b7__0) 
                                               << 7U)) 
                                     | ((0x40U & ((IData)(vlSelf->regs__DOT____VdfgTmp_h704d72b7__0) 
                                                  << 5U)) 
                                        | ((0x20U & 
                                            ((IData)(vlSelf->regs__DOT____VdfgTmp_h704d72b7__0) 
                                             << 3U)) 
                                           | (0x10U 
                                              & ((IData)(vlSelf->regs__DOT____VdfgTmp_h704d72b7__0) 
                                                 << 1U))))));
        vlSelf->__PVT__regs__DOT__msi_reset = __Vdly__regs__DOT__msi_reset;
        vlSelf->__PVT__regs__DOT__msr = __Vdly__regs__DOT__msr;
        if (vlSelf->__PVT__regs__DOT__rf_pop) {
            __Vdly__regs__DOT__rf_pop = 0U;
        } else if ((((IData)(vlSelf->__PVT__re_o) & 
                     (0U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                    & (~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                          >> 7U)))) {
            __Vdly__regs__DOT__rf_pop = 1U;
        }
        if (vlSelf->__PVT__regs__DOT__serial_in) {
            __Vdly__regs__DOT__receiver__DOT__counter_b 
                = (0xffU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value) 
                            >> 2U));
        } else if (((IData)(vlSelf->__PVT__regs__DOT__enable) 
                    & (0U != (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b)))) {
            __Vdly__regs__DOT__receiver__DOT__counter_b 
                = (0xffU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b) 
                            - (IData)(1U)));
        }
        if (((IData)(vlSelf->__PVT__regs__DOT__lsr5r) 
             & (IData)(vlSelf->__PVT__regs__DOT__fifo_write))) {
            __Vdly__regs__DOT__block_cnt = vlSelf->__PVT__regs__DOT__block_value;
        } else if (((IData)(vlSelf->__PVT__regs__DOT__enable) 
                    & (0U != (IData)(vlSelf->__PVT__regs__DOT__block_cnt)))) {
            __Vdly__regs__DOT__block_cnt = (0xffU & 
                                            ((IData)(vlSelf->__PVT__regs__DOT__block_cnt) 
                                             - (IData)(1U)));
        }
        vlSelf->__PVT__regs__DOT__block_cnt = __Vdly__regs__DOT__block_cnt;
        vlSelf->__PVT__regs__DOT__lsr5r = __Vdly__regs__DOT__lsr5r;
        if ((((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
              | (IData)(vlSelf->__PVT__regs__DOT__rf_pop)) 
             | (0U == (IData)(vlSelf->__PVT__regs__DOT__rf_count)))) {
            __Vdly__regs__DOT__counter_t = vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value;
        } else if (((IData)(vlSelf->__PVT__regs__DOT__enable) 
                    & (0U != (IData)(vlSelf->__PVT__regs__DOT__counter_t)))) {
            __Vdly__regs__DOT__counter_t = (0x3ffU 
                                            & ((IData)(vlSelf->__PVT__regs__DOT__counter_t) 
                                               - (IData)(1U)));
        }
        vlSelf->__PVT__regs__DOT__counter_t = __Vdly__regs__DOT__counter_t;
        if (vlSelf->__PVT__regs__DOT__rf_push_pulse) {
            __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 
                = (0xffU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in) 
                            >> 3U));
            __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 1U;
            __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 
                = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
        }
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[1U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[2U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[3U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[4U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[5U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[6U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[7U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[8U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[9U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xaU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xbU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xcU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xdU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xeU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xfU] = 0U;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[__Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16] 
            = __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16;
    }
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        __Vdly__regs__DOT__dlc = 0U;
        __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top = 0U;
        __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom = 0U;
        __Vdly__regs__DOT__rf_count = 0U;
        __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0 = 1U;
    } else {
        __Vdly__regs__DOT__dlc = (0xffffU & ((1U & 
                                              ((IData)(vlSelf->__PVT__regs__DOT__start_dlc) 
                                               | (~ (IData)(
                                                            (0U 
                                                             != (IData)(vlSelf->__PVT__regs__DOT__dlc))))))
                                              ? ((IData)(vlSelf->__PVT__regs__DOT__dl) 
                                                 - (IData)(1U))
                                              : ((IData)(vlSelf->__PVT__regs__DOT__dlc) 
                                                 - (IData)(1U))));
        if (vlSelf->__PVT__regs__DOT__rx_reset) {
            __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top = 0U;
            __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom = 0U;
            __Vdly__regs__DOT__rf_count = 0U;
            __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16 = 1U;
        } else if ((2U == (((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__rf_pop)))) {
            if ((0x10U > (IData)(vlSelf->__PVT__regs__DOT__rf_count))) {
                __Vdly__regs__DOT__rf_count = (0x1fU 
                                               & ((IData)(1U) 
                                                  + (IData)(vlSelf->__PVT__regs__DOT__rf_count)));
                __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 
                    = (7U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in));
                __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 1U;
                __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 
                    = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
                __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top 
                    = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1;
            }
        } else if ((1U == (((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__rf_pop)))) {
            if ((0U < (IData)(vlSelf->__PVT__regs__DOT__rf_count))) {
                __Vdly__regs__DOT__rf_count = (0x1fU 
                                               & ((IData)(vlSelf->__PVT__regs__DOT__rf_count) 
                                                  - (IData)(1U)));
                __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 = 1U;
                __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 
                    = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
                __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom 
                    = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom)));
            }
        } else if ((3U == (((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__rf_pop)))) {
            __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom 
                = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom)));
            __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 
                = (7U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in));
            __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 1U;
            __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 
                = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
            __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top 
                = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1;
        }
    }
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top 
        = __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[1U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[2U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[3U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[4U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[5U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[6U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[7U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[8U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[9U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xaU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xbU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xcU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xdU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xeU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xfU] = 0U;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[1U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[2U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[3U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[4U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[5U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[6U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[7U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[8U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[9U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xaU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xbU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xcU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xdU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xeU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xfU] = 0U;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[__Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32] 
            = __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[__Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33] = 0U;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[__Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34] 
            = __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34;
    }
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom 
        = __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0 = 1U;
    } else if (vlSelf->__PVT__regs__DOT__tf_push) {
        __Vdlyvval__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 
            = vlSelf->__PVT__wb_interface__DOT__wb_dat_is;
        __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 1U;
        __Vdlyvdim0__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 
            = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top;
    }
    if (__Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0) {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[1U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[2U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[3U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[4U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[5U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[6U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[7U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[8U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[9U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xaU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xbU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xcU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xdU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xeU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xfU] = 0U;
    }
    if (__Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16) {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[__Vdlyvdim0__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16] 
            = __Vdlyvval__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16;
    }
    vlSelf->__PVT__regs__DOT__lsr6_d = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                        | (IData)(vlSelf->__PVT__regs__DOT__lsr6));
    vlSelf->__PVT__regs__DOT__lsr7_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & (IData)(vlSelf->__PVT__regs__DOT__lsr7));
    vlSelf->__PVT__regs__DOT__lsr5_d = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                        | (IData)(vlSelf->__PVT__regs__DOT__lsr5));
    vlSelf->__PVT__regs__DOT__lsr4_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & ((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                           >> 2U));
    vlSelf->__PVT__regs__DOT__lsr3_d = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                              & (IData)(vlSelf->__VdfgTmp_h65700650__0)));
    vlSelf->__PVT__regs__DOT__lsr2_d = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                              & ((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                                 >> 1U)));
    vlSelf->__PVT__regs__DOT__lsr0_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & (IData)(vlSelf->__PVT__regs__DOT__lsr0));
    vlSelf->__PVT__regs__DOT__ms_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                          & (IData)(vlSelf->__PVT__regs__DOT__ms_int));
    vlSelf->__PVT__regs__DOT__ti_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                          & (IData)(vlSelf->__PVT__regs__DOT__ti_int));
    vlSelf->__PVT__regs__DOT__rls_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                           & (IData)(vlSelf->__PVT__regs__DOT__rls_int));
    vlSelf->__PVT__regs__DOT__rda_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                           & (IData)(vlSelf->__PVT__regs__DOT__rda_int));
    vlSelf->__PVT__regs__DOT__thre_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                            & (IData)(vlSelf->__PVT__regs__DOT__thre_int));
    __Vtableidx4 = (((IData)(vlSelf->__PVT__regs__DOT__ms_int_pnd) 
                     << 5U) | (((IData)(vlSelf->__PVT__regs__DOT__thre_int_pnd) 
                                << 4U) | (((IData)(vlSelf->__PVT__regs__DOT__ti_int_pnd) 
                                           << 3U) | 
                                          (((IData)(vlSelf->__PVT__regs__DOT__rda_int) 
                                            << 2U) 
                                           | (((IData)(vlSelf->__PVT__regs__DOT__rls_int_pnd) 
                                               << 1U) 
                                              | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))))));
    vlSelf->__PVT__regs__DOT__iir = Vtb_top__ConstPool__TABLE_h8baa9fa4_0
        [__Vtableidx4];
    vlSelf->__PVT__regs__DOT__lsr1_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & (IData)(vlSelf->__PVT__regs__DOT__rf_overrun));
    vlSelf->__PVT__regs__DOT__start_dlc = ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                           && (((IData)(vlSelf->__PVT__we_o) 
                                                & (0U 
                                                   == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                                               && (1U 
                                                   & ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                      >> 7U))));
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1 
        = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top)));
    vlSelf->__PVT__regs__DOT__i_uart_sync_flops__DOT__flop_0 
        = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
           | (IData)(vlSymsp->TOP__tb_top.__PVT__I_UART_RX_PAD));
    vlSelf->__PVT__wb_interface__DOT__wb_stb_is = (
                                                   (1U 
                                                    & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                                   && (1U 
                                                       & ((IData)(vlSymsp->TOP__tb_top__DUT.wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                                          >> 4U)));
    vlSelf->__PVT__wb_interface__DOT__wb_cyc_is = (
                                                   (1U 
                                                    & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                                   && (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_m2s_io_cyc));
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__wb_dat_o = 0U;
        vlSelf->__PVT__regs__DOT__mcr = 0U;
        vlSelf->__PVT__regs__DOT__fcr = 3U;
    } else {
        vlSelf->__PVT__wb_dat_o = vlSelf->__PVT__wb_dat8_o;
        if (((IData)(vlSelf->__PVT__we_o) & (4U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            vlSelf->__PVT__regs__DOT__mcr = (0x1fU 
                                             & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is));
        }
        if (((IData)(vlSelf->__PVT__we_o) & (2U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            vlSelf->__PVT__regs__DOT__fcr = (3U & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is) 
                                                   >> 6U));
        }
    }
    __Vtableidx2 = vlSelf->__PVT__regs__DOT__fcr;
    vlSelf->__PVT__regs__DOT__trigger_level = Vtb_top__ConstPool__TABLE_h9e057a56_0
        [__Vtableidx2];
    vlSelf->__VdfgTmp_h65700650__0 = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
        [vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom];
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__scratch = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__overrun = 0U;
        vlSelf->__PVT__regs__DOT__delayed_modem_signals = 0U;
        vlSelf->__PVT__regs__DOT__ier = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top = 0U;
        __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom = 0U;
        __Vdly__regs__DOT__tf_count = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
            = __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
        __Vdly__regs__DOT__receiver__DOT__rstate = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0U;
        __Vdly__regs__DOT__receiver__DOT__rbit_counter = 0U;
        __Vdly__regs__DOT__receiver__DOT__rparity_xor = 0U;
        __Vdly__regs__DOT__receiver__DOT__rframing_error = 0U;
        __Vdly__regs__DOT__receiver__DOT__rparity_error = 0U;
        __Vdly__regs__DOT__receiver__DOT__rparity = 0U;
        __Vdly__regs__DOT__receiver__DOT__rshift = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in = 0U;
    } else {
        if (((IData)(vlSelf->__PVT__we_o) & (7U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            vlSelf->__PVT__regs__DOT__scratch = vlSelf->__PVT__wb_interface__DOT__wb_dat_is;
        }
        if (((IData)(vlSelf->__PVT__regs__DOT__tx_reset) 
             | (IData)(vlSelf->__PVT__regs__DOT__lsr_mask))) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__overrun = 0U;
        } else if (((IData)(vlSelf->__PVT__regs__DOT__tf_push) 
                    & (0x10U == (IData)(vlSelf->__PVT__regs__DOT__tf_count)))) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__overrun = 1U;
        }
        vlSelf->__PVT__regs__DOT__delayed_modem_signals = 0xfU;
        if (((IData)(vlSelf->__PVT__we_o) & (1U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            if ((1U & (~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                          >> 7U)))) {
                vlSelf->__PVT__regs__DOT__ier = (0xfU 
                                                 & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is));
            }
        }
        if (vlSelf->__PVT__regs__DOT__tx_reset) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top = 0U;
            __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom = 0U;
            __Vdly__regs__DOT__tf_count = 0U;
        } else if ((2U == (((IData)(vlSelf->__PVT__regs__DOT__tf_push) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop)))) {
            if ((0x10U > (IData)(vlSelf->__PVT__regs__DOT__tf_count))) {
                __Vdly__regs__DOT__tf_count = (0x1fU 
                                               & ((IData)(1U) 
                                                  + (IData)(vlSelf->__PVT__regs__DOT__tf_count)));
                vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top 
                    = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1;
            }
        } else if ((1U == (((IData)(vlSelf->__PVT__regs__DOT__tf_push) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop)))) {
            if ((0U < (IData)(vlSelf->__PVT__regs__DOT__tf_count))) {
                __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
                    = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom)));
                __Vdly__regs__DOT__tf_count = (0x1fU 
                                               & ((IData)(vlSelf->__PVT__regs__DOT__tf_count) 
                                                  - (IData)(1U)));
            }
        } else if ((3U == (((IData)(vlSelf->__PVT__regs__DOT__tf_push) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop)))) {
            __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
                = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom)));
            vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top 
                = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1;
        }
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
            = __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
        if (vlSelf->__PVT__regs__DOT__enable) {
            if ((8U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                if ((4U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    __Vdly__regs__DOT__receiver__DOT__rstate = 0U;
                } else if ((2U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                        __Vdly__regs__DOT__receiver__DOT__rstate = 0U;
                    } else if (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                | (0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b)))) {
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in 
                            = ((0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b))
                                ? 4U : (((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                         << 3U) | (
                                                   ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error) 
                                                    << 1U) 
                                                   | (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error))));
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 1U;
                        __Vdly__regs__DOT__receiver__DOT__rstate = 0U;
                    } else if ((1U & (~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error)))) {
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in 
                            = (((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                << 3U) | (((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error) 
                                           << 1U) | (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error)));
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 1U;
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                        __Vdly__regs__DOT__receiver__DOT__rstate = 1U;
                    }
                } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0) {
                        __Vdly__regs__DOT__receiver__DOT__rstate = 4U;
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                    } else {
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                            = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                    }
                } else {
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                    __Vdly__regs__DOT__receiver__DOT__rparity_xor 
                        = (1U & (VL_REDXOR_8(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                 ^ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity)));
                    __Vdly__regs__DOT__receiver__DOT__rstate = 5U;
                }
            } else if ((4U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                if ((2U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                        if ((0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter))) {
                            if ((8U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                                __Vdly__regs__DOT__receiver__DOT__rstate = 3U;
                            } else {
                                __Vdly__regs__DOT__receiver__DOT__rstate = 4U;
                                __Vdly__regs__DOT__receiver__DOT__rparity_error = 0U;
                            }
                        } else {
                            __Vdly__regs__DOT__receiver__DOT__rbit_counter 
                                = (7U & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter) 
                                         - (IData)(1U)));
                            __Vdly__regs__DOT__receiver__DOT__rstate = 2U;
                        }
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                    } else {
                        __Vdly__regs__DOT__receiver__DOT__rbit_counter 
                            = ((2U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                ? ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                    ? 7U : 6U) : ((1U 
                                                   & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                                   ? 5U
                                                   : 4U));
                        if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0) {
                            __Vdly__regs__DOT__receiver__DOT__rstate = 2U;
                            vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                            __Vdly__regs__DOT__receiver__DOT__rshift = 0U;
                        } else {
                            __Vdly__regs__DOT__receiver__DOT__rstate = 6U;
                            vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                                = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                        }
                    }
                } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    __Vdly__regs__DOT__receiver__DOT__rparity_error 
                        = (1U & ((0x10U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                  ? ((0x20U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                      ? (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity)
                                      : (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor))
                                  : ((0x20U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                      ? (~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity))
                                      : (~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor)))));
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                    __Vdly__regs__DOT__receiver__DOT__rstate = 9U;
                } else {
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7) {
                        __Vdly__regs__DOT__receiver__DOT__rframing_error 
                            = (1U & (~ (IData)(vlSelf->__PVT__regs__DOT__serial_in)));
                        __Vdly__regs__DOT__receiver__DOT__rstate = 0xaU;
                    }
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                }
            } else if ((2U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7) {
                        __Vdly__regs__DOT__receiver__DOT__rparity 
                            = vlSelf->__PVT__regs__DOT__serial_in;
                        __Vdly__regs__DOT__receiver__DOT__rstate = 8U;
                    }
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                } else {
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7) {
                        if ((2U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                            if ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                                __Vdly__regs__DOT__receiver__DOT__rshift 
                                    = (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                        << 7U) | (0x7fU 
                                                  & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                                     >> 1U)));
                            } else {
                                __Vdly__regs__DOT__receiver__DOT__rshift 
                                    = ((0x80U & (IData)(__Vdly__regs__DOT__receiver__DOT__rshift)) 
                                       | (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                           << 6U) | 
                                          (0x3fU & 
                                           ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                            >> 1U))));
                            }
                        } else {
                            __Vdly__regs__DOT__receiver__DOT__rshift 
                                = ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                    ? ((0xc0U & (IData)(__Vdly__regs__DOT__receiver__DOT__rshift)) 
                                       | (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                           << 5U) | 
                                          (0x1fU & 
                                           ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                            >> 1U))))
                                    : ((0xe0U & (IData)(__Vdly__regs__DOT__receiver__DOT__rshift)) 
                                       | (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                           << 4U) | 
                                          (0xfU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                                   >> 1U)))));
                        }
                    }
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0) {
                        __Vdly__regs__DOT__receiver__DOT__rstate = 7U;
                    }
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                }
            } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 0U;
                if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7) {
                    __Vdly__regs__DOT__receiver__DOT__rstate 
                        = ((IData)(vlSelf->__PVT__regs__DOT__serial_in)
                            ? 0U : 6U);
                }
                vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                    = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
            } else {
                vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 0U;
                vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in = 0U;
                vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                if (((~ (IData)(vlSelf->__PVT__regs__DOT__serial_in)) 
                     & (0U != (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b)))) {
                    __Vdly__regs__DOT__receiver__DOT__rstate = 1U;
                }
            }
        }
    }
    vlSelf->__PVT__regs__DOT__receiver__DOT__rstate 
        = __Vdly__regs__DOT__receiver__DOT__rstate;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter 
        = __Vdly__regs__DOT__receiver__DOT__rbit_counter;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor 
        = __Vdly__regs__DOT__receiver__DOT__rparity_xor;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error 
        = __Vdly__regs__DOT__receiver__DOT__rframing_error;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error 
        = __Vdly__regs__DOT__receiver__DOT__rparity_error;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity 
        = __Vdly__regs__DOT__receiver__DOT__rparity;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rshift 
        = __Vdly__regs__DOT__receiver__DOT__rshift;
    vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b 
        = __Vdly__regs__DOT__receiver__DOT__counter_b;
    vlSelf->__PVT__regs__DOT__thre_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                           >> 1U) & (IData)(vlSelf->__PVT__regs__DOT__lsr5r));
    vlSelf->__PVT__regs__DOT__ms_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                         >> 3U) & (0U 
                                                   != 
                                                   (0xfU 
                                                    & (IData)(vlSelf->__PVT__regs__DOT__msr))));
    vlSelf->__PVT__regs__DOT__rls_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                          >> 2U) & 
                                         ((IData)(vlSelf->__PVT__regs__DOT__lsr1r) 
                                          | ((IData)(vlSelf->__PVT__regs__DOT__lsr2r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr3r) 
                                                | (IData)(vlSelf->__PVT__regs__DOT__lsr4r)))));
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1 
        = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top)));
    vlSelf->__PVT__regs__DOT__tx_reset = ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                          && (((IData)(vlSelf->__PVT__we_o) 
                                               & (2U 
                                                  == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                                              && (1U 
                                                  & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is) 
                                                     >> 2U))));
    vlSelf->__PVT__regs__DOT__tf_push = ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                         && (((IData)(vlSelf->__PVT__we_o) 
                                              & (0U 
                                                 == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                                             && (1U 
                                                 & (~ 
                                                    ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                     >> 7U)))));
    wb_interface__DOT____VdfgTmp_h0129754c__0 = ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_stb_is) 
                                                 & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_cyc_is) 
                                                    & (IData)(vlSelf->__PVT__wb_interface__DOT__wre)));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7 
        = (7U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1 
        = (0xfU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16) 
                   - (IData)(1U)));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0 
        = (0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16));
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__rf_overrun = 0U;
    } else if (((IData)(vlSelf->__PVT__regs__DOT__rx_reset) 
                | (IData)(vlSelf->__PVT__regs__DOT__lsr_mask))) {
        vlSelf->__PVT__regs__DOT__rf_overrun = 0U;
    } else if ((((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
                 & (~ (IData)(vlSelf->__PVT__regs__DOT__rf_pop))) 
                & (0x10U == (IData)(vlSelf->__PVT__regs__DOT__rf_count)))) {
        vlSelf->__PVT__regs__DOT__rf_overrun = 1U;
    }
    vlSelf->__PVT__regs__DOT__rf_pop = __Vdly__regs__DOT__rf_pop;
    vlSelf->__PVT__regs__DOT__rf_push_pulse = ((~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push_q)) 
                                               & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push));
    vlSelf->__PVT__regs__DOT__rf_count = __Vdly__regs__DOT__rf_count;
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        __Vdly__regs__DOT__tstate = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 1U;
        __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
        __Vdly__regs__DOT__transmitter__DOT__shift_out = 0U;
        __Vdly__regs__DOT__transmitter__DOT__bit_out = 0U;
        __Vdly__regs__DOT__transmitter__DOT__parity_xor = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 0U;
        __Vdly__regs__DOT__transmitter__DOT__bit_counter = 0U;
    } else if (vlSelf->__PVT__regs__DOT__enable) {
        if ((4U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
            if ((2U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
                __Vdly__regs__DOT__tstate = 0U;
            } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
                vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 1U;
                if ((2U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                    if ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                        __Vdly__regs__DOT__transmitter__DOT__bit_counter = 7U;
                        __Vdly__regs__DOT__transmitter__DOT__parity_xor 
                            = (1U & VL_REDXOR_8(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out));
                    } else {
                        __Vdly__regs__DOT__transmitter__DOT__bit_counter = 6U;
                        __Vdly__regs__DOT__transmitter__DOT__parity_xor 
                            = (1U & VL_REDXOR_32((0x7fU 
                                                  & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out))));
                    }
                } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                    __Vdly__regs__DOT__transmitter__DOT__bit_counter = 5U;
                    __Vdly__regs__DOT__transmitter__DOT__parity_xor 
                        = (1U & VL_REDXOR_32((0x3fU 
                                              & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out))));
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__bit_counter = 4U;
                    __Vdly__regs__DOT__transmitter__DOT__parity_xor 
                        = (1U & VL_REDXOR_32((0x1fU 
                                              & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out))));
                }
                __Vdly__regs__DOT__transmitter__DOT__shift_out 
                    = (0x7fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out) 
                                >> 1U));
                __Vdly__regs__DOT__transmitter__DOT__bit_out 
                    = (1U & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out));
                __Vdly__regs__DOT__tstate = 1U;
            } else {
                if ((0U != (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                    if ((1U == (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                        __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
                        __Vdly__regs__DOT__tstate = 0U;
                    } else {
                        __Vdly__regs__DOT__transmitter__DOT__counter 
                            = (0x1fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter) 
                                        - (IData)(1U)));
                    }
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__counter 
                        = ((0U == (4U & (IData)(vlSelf->__PVT__regs__DOT__lcr)))
                            ? 0xdU : ((4U == (7U & (IData)(vlSelf->__PVT__regs__DOT__lcr)))
                                       ? 0x15U : 0x1dU));
                }
                vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 1U;
            }
        } else if ((2U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
            if ((1U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
                if ((0U != (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                    if ((1U == (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                        __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
                        __Vdly__regs__DOT__tstate = 4U;
                    } else {
                        __Vdly__regs__DOT__transmitter__DOT__counter 
                            = (0x1fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter) 
                                        - (IData)(1U)));
                    }
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__counter = 0xfU;
                }
                vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp 
                    = vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out;
            } else {
                vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp 
                    = vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out;
                if ((0U != (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                    if ((1U == (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                        if ((0U < (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter))) {
                            __Vdly__regs__DOT__transmitter__DOT__bit_counter 
                                = (7U & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter) 
                                         - (IData)(1U)));
                            __Vdly__regs__DOT__transmitter__DOT__shift_out 
                                = ((0x40U & (IData)(__Vdly__regs__DOT__transmitter__DOT__shift_out)) 
                                   | (0x3fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out) 
                                               >> 1U)));
                            __Vdly__regs__DOT__transmitter__DOT__bit_out 
                                = (1U & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out));
                            __Vdly__regs__DOT__tstate = 2U;
                        } else if ((8U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                            __Vdly__regs__DOT__transmitter__DOT__bit_out 
                                = ((0x10U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                    ? ((1U & (~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                 >> 5U))) 
                                       && (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor))
                                    : ((1U & ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                              >> 5U)) 
                                       || (1U & (~ (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor)))));
                            __Vdly__regs__DOT__tstate = 3U;
                        } else {
                            __Vdly__regs__DOT__tstate = 4U;
                        }
                        __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
                    } else {
                        __Vdly__regs__DOT__transmitter__DOT__counter 
                            = (0x1fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter) 
                                        - (IData)(1U)));
                    }
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__counter = 0xfU;
                }
            }
        } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 0U;
            if ((0U != (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                if ((1U == (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                    __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
                    __Vdly__regs__DOT__tstate = 2U;
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__counter 
                        = (0x1fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter) 
                                    - (IData)(1U)));
                }
            } else {
                __Vdly__regs__DOT__transmitter__DOT__counter = 0xfU;
            }
            vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 0U;
        } else if ((0U != (IData)(vlSelf->__PVT__regs__DOT__tf_count))) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 0U;
            vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 1U;
            __Vdly__regs__DOT__tstate = 5U;
        } else {
            __Vdly__regs__DOT__tstate = 0U;
            vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 1U;
        }
    } else {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 0U;
    }
    vlSelf->__PVT__regs__DOT__transmitter__DOT__counter 
        = __Vdly__regs__DOT__transmitter__DOT__counter;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out 
        = __Vdly__regs__DOT__transmitter__DOT__shift_out;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out 
        = __Vdly__regs__DOT__transmitter__DOT__bit_out;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor 
        = __Vdly__regs__DOT__transmitter__DOT__parity_xor;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter 
        = __Vdly__regs__DOT__transmitter__DOT__bit_counter;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram
        [vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom];
    vlSelf->__PVT__regs__DOT__tstate = __Vdly__regs__DOT__tstate;
    vlSelf->__PVT__regs__DOT__tf_count = __Vdly__regs__DOT__tf_count;
    vlSelf->__PVT__re_o = ((~ (IData)(vlSelf->__PVT__wb_interface__DOT__wb_we_is)) 
                           & (IData)(wb_interface__DOT____VdfgTmp_h0129754c__0));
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
    vlSelf->__PVT__regs__DOT__lsr0 = ((0U == (IData)(vlSelf->__PVT__regs__DOT__rf_count)) 
                                      & (IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse));
    vlSelf->__PVT__regs__DOT__rda_int = ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                         & ((IData)(vlSelf->__PVT__regs__DOT__rf_count) 
                                            >= (IData)(vlSelf->__PVT__regs__DOT__trigger_level)));
    vlSelf->__PVT__regs__DOT__ti_int = ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                        & ((0U == (IData)(vlSelf->__PVT__regs__DOT__counter_t)) 
                                           & (0U != (IData)(vlSelf->__PVT__regs__DOT__rf_count))));
    vlSelf->__PVT__regs__DOT__rx_reset = ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                          && (((IData)(vlSelf->__PVT__we_o) 
                                               & (2U 
                                                  == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                                              && (1U 
                                                  & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is) 
                                                     >> 1U))));
    vlSelf->__PVT__regs__DOT__lsr5 = ((~ (IData)((0U 
                                                  != (IData)(vlSelf->__PVT__regs__DOT__block_cnt)))) 
                                      & (0U == (IData)(vlSelf->__PVT__regs__DOT__tf_count)));
    vlSelf->__PVT__regs__DOT__enable = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & ((0U != (IData)(vlSelf->__PVT__regs__DOT__dl)) 
                                           & (~ (IData)(
                                                        (0U 
                                                         != (IData)(vlSelf->__PVT__regs__DOT__dlc))))));
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__dl = (0xffU & (IData)(vlSelf->__PVT__regs__DOT__dl));
        vlSelf->__PVT__regs__DOT__dl = (0xff00U & (IData)(vlSelf->__PVT__regs__DOT__dl));
        vlSelf->__PVT__regs__DOT__lcr = 3U;
        vlSelf->__PVT__wb_interface__DOT__wb_dat_is = 0U;
        vlSelf->__PVT__wb_interface__DOT__wb_adr_is = 0U;
    } else {
        if (((IData)(vlSelf->__PVT__we_o) & (1U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            if ((0x80U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                vlSelf->__PVT__regs__DOT__dl = ((0xffU 
                                                 & (IData)(vlSelf->__PVT__regs__DOT__dl)) 
                                                | ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is) 
                                                   << 8U));
            }
        }
        if (((IData)(vlSelf->__PVT__we_o) & (0U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            if ((0x80U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                vlSelf->__PVT__regs__DOT__dl = ((0xff00U 
                                                 & (IData)(vlSelf->__PVT__regs__DOT__dl)) 
                                                | (IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is));
            }
        }
        if (((IData)(vlSelf->__PVT__we_o) & (3U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            vlSelf->__PVT__regs__DOT__lcr = vlSelf->__PVT__wb_interface__DOT__wb_dat_is;
        }
        vlSelf->__PVT__wb_interface__DOT__wb_dat_is 
            = (0xffU & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_m2s_io_dat));
        vlSelf->__PVT__wb_interface__DOT__wb_adr_is 
            = (7U & (vlSymsp->TOP__tb_top__DUT.__PVT__wb_m2s_io_adr 
                     >> 2U));
    }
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
    vlSelf->__PVT__regs__DOT__lsr6 = ((IData)(vlSelf->__PVT__regs__DOT__lsr5) 
                                      & (0U == (IData)(vlSelf->__PVT__regs__DOT__tstate)));
    vlSelf->__PVT__regs__DOT__dlc = __Vdly__regs__DOT__dlc;
    vlSelf->__PVT__we_o = ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_we_is) 
                           & (IData)(wb_interface__DOT____VdfgTmp_h0129754c__0));
    __Vtableidx3 = vlSelf->__PVT__regs__DOT__lcr;
    vlSelf->__PVT__regs__DOT__block_value = Vtb_top__ConstPool__TABLE_hc0dde5b8_0
        [__Vtableidx3];
    __Vtableidx5 = vlSelf->__PVT__regs__DOT__lcr;
    vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value 
        = Vtb_top__ConstPool__TABLE_h13b579b2_0[__Vtableidx5];
    vlSelf->__PVT__regs__DOT__lsr_mask_condition = 
        ((IData)(vlSelf->__PVT__re_o) & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                             >> 7U)) 
                                         & (5U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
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
}

VL_INLINE_OPT void Vtb_top_uart_top___nba_sequent__TOP__tb_top__DUT__uart16550_0__1(Vtb_top_uart_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+          Vtb_top_uart_top___nba_sequent__TOP__tb_top__DUT__uart16550_0__1\n"); );
    // Body
    vlSelf->__PVT__int_o = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                  & ((IData)(vlSelf->__PVT__regs__DOT__rls_int_pnd)
                                      ? (~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask))
                                      : ((IData)(vlSelf->__PVT__regs__DOT__rda_int_pnd) 
                                         | ((IData)(vlSelf->__PVT__regs__DOT__ti_int_pnd)
                                             ? (~ (IData)(vlSelf->__PVT__regs__DOT__fifo_read))
                                             : ((IData)(vlSelf->__PVT__regs__DOT__thre_int_pnd)
                                                 ? 
                                                (~ 
                                                 ((IData)(vlSelf->__PVT__regs__DOT__fifo_write) 
                                                  & (IData)(vlSelf->__PVT__regs__DOT__iir_read)))
                                                 : 
                                                ((IData)(vlSelf->__PVT__regs__DOT__ms_int_pnd) 
                                                 & (~ (IData)(vlSelf->__PVT__regs__DOT__msr_read)))))))));
    vlSelf->__PVT__regs__DOT__rda_int_pnd = vlSelf->__Vdly__regs__DOT__rda_int_pnd;
    vlSelf->__PVT__regs__DOT__rls_int_pnd = vlSelf->__Vdly__regs__DOT__rls_int_pnd;
    vlSelf->__PVT__regs__DOT__ti_int_pnd = vlSelf->__Vdly__regs__DOT__ti_int_pnd;
    vlSelf->__PVT__regs__DOT__thre_int_pnd = vlSelf->__Vdly__regs__DOT__thre_int_pnd;
    vlSelf->__PVT__regs__DOT__ms_int_pnd = vlSelf->__Vdly__regs__DOT__ms_int_pnd;
    vlSelf->__PVT__regs__DOT__fifo_read = ((IData)(vlSelf->__PVT__re_o) 
                                           & (IData)(vlSelf->regs__DOT____VdfgTmp_h75460ee5__0));
    vlSelf->__PVT__regs__DOT__iir_read = ((IData)(vlSelf->__PVT__re_o) 
                                          & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                 >> 7U)) 
                                             & (2U 
                                                == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
    vlSelf->__PVT__regs__DOT__msr_read = ((IData)(vlSelf->__PVT__re_o) 
                                          & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                 >> 7U)) 
                                             & (6U 
                                                == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
    vlSelf->__PVT__regs__DOT__fifo_write = ((IData)(vlSelf->__PVT__we_o) 
                                            & (IData)(vlSelf->regs__DOT____VdfgTmp_h75460ee5__0));
    vlSelf->__PVT__regs__DOT__lsr_mask = ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask_d)) 
                                          & (IData)(vlSelf->__PVT__regs__DOT__lsr_mask_condition));
}

VL_INLINE_OPT void Vtb_top_uart_top___nba_sequent__TOP__tb_top__DUT__uart16550_1__0(Vtb_top_uart_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+          Vtb_top_uart_top___nba_sequent__TOP__tb_top__DUT__uart16550_1__0\n"); );
    // Init
    CData/*0:0*/ wb_interface__DOT____VdfgTmp_h0129754c__0;
    wb_interface__DOT____VdfgTmp_h0129754c__0 = 0;
    CData/*4:0*/ __Vtableidx6;
    __Vtableidx6 = 0;
    CData/*1:0*/ __Vtableidx7;
    __Vtableidx7 = 0;
    CData/*7:0*/ __Vtableidx8;
    __Vtableidx8 = 0;
    CData/*5:0*/ __Vtableidx9;
    __Vtableidx9 = 0;
    CData/*7:0*/ __Vtableidx10;
    __Vtableidx10 = 0;
    CData/*0:0*/ __Vdly__regs__DOT__rf_pop;
    __Vdly__regs__DOT__rf_pop = 0;
    CData/*0:0*/ __Vdly__regs__DOT__msi_reset;
    __Vdly__regs__DOT__msi_reset = 0;
    CData/*7:0*/ __Vdly__regs__DOT__msr;
    __Vdly__regs__DOT__msr = 0;
    CData/*0:0*/ __Vdly__regs__DOT__lsr5r;
    __Vdly__regs__DOT__lsr5r = 0;
    SData/*15:0*/ __Vdly__regs__DOT__dlc;
    __Vdly__regs__DOT__dlc = 0;
    CData/*7:0*/ __Vdly__regs__DOT__block_cnt;
    __Vdly__regs__DOT__block_cnt = 0;
    CData/*2:0*/ __Vdly__regs__DOT__tstate;
    __Vdly__regs__DOT__tstate = 0;
    CData/*4:0*/ __Vdly__regs__DOT__transmitter__DOT__counter;
    __Vdly__regs__DOT__transmitter__DOT__counter = 0;
    CData/*6:0*/ __Vdly__regs__DOT__transmitter__DOT__shift_out;
    __Vdly__regs__DOT__transmitter__DOT__shift_out = 0;
    CData/*0:0*/ __Vdly__regs__DOT__transmitter__DOT__bit_out;
    __Vdly__regs__DOT__transmitter__DOT__bit_out = 0;
    CData/*0:0*/ __Vdly__regs__DOT__transmitter__DOT__parity_xor;
    __Vdly__regs__DOT__transmitter__DOT__parity_xor = 0;
    CData/*2:0*/ __Vdly__regs__DOT__transmitter__DOT__bit_counter;
    __Vdly__regs__DOT__transmitter__DOT__bit_counter = 0;
    CData/*3:0*/ __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
    __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom = 0;
    CData/*4:0*/ __Vdly__regs__DOT__tf_count;
    __Vdly__regs__DOT__tf_count = 0;
    CData/*3:0*/ __Vdly__regs__DOT__receiver__DOT__rstate;
    __Vdly__regs__DOT__receiver__DOT__rstate = 0;
    CData/*2:0*/ __Vdly__regs__DOT__receiver__DOT__rbit_counter;
    __Vdly__regs__DOT__receiver__DOT__rbit_counter = 0;
    CData/*0:0*/ __Vdly__regs__DOT__receiver__DOT__rparity_xor;
    __Vdly__regs__DOT__receiver__DOT__rparity_xor = 0;
    CData/*0:0*/ __Vdly__regs__DOT__receiver__DOT__rframing_error;
    __Vdly__regs__DOT__receiver__DOT__rframing_error = 0;
    CData/*0:0*/ __Vdly__regs__DOT__receiver__DOT__rparity_error;
    __Vdly__regs__DOT__receiver__DOT__rparity_error = 0;
    CData/*0:0*/ __Vdly__regs__DOT__receiver__DOT__rparity;
    __Vdly__regs__DOT__receiver__DOT__rparity = 0;
    CData/*7:0*/ __Vdly__regs__DOT__receiver__DOT__rshift;
    __Vdly__regs__DOT__receiver__DOT__rshift = 0;
    CData/*7:0*/ __Vdly__regs__DOT__receiver__DOT__counter_b;
    __Vdly__regs__DOT__receiver__DOT__counter_b = 0;
    SData/*9:0*/ __Vdly__regs__DOT__counter_t;
    __Vdly__regs__DOT__counter_t = 0;
    CData/*3:0*/ __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
    __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top = 0;
    CData/*3:0*/ __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
    __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom = 0;
    CData/*4:0*/ __Vdly__regs__DOT__rf_count;
    __Vdly__regs__DOT__rf_count = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32;
    __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 0;
    CData/*2:0*/ __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32;
    __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33;
    __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34;
    __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 0;
    CData/*2:0*/ __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34;
    __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0;
    __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16;
    __Vdlyvdim0__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 0;
    CData/*7:0*/ __Vdlyvval__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16;
    __Vdlyvval__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16;
    __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0 = 0;
    CData/*3:0*/ __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16;
    __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 0;
    CData/*7:0*/ __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16;
    __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 0;
    CData/*0:0*/ __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 0;
    // Body
    __Vdly__regs__DOT__msi_reset = vlSelf->__PVT__regs__DOT__msi_reset;
    __Vdly__regs__DOT__msr = vlSelf->__PVT__regs__DOT__msr;
    __Vdly__regs__DOT__lsr5r = vlSelf->__PVT__regs__DOT__lsr5r;
    __Vdly__regs__DOT__rf_pop = vlSelf->__PVT__regs__DOT__rf_pop;
    vlSelf->__Vdly__regs__DOT__ms_int_pnd = vlSelf->__PVT__regs__DOT__ms_int_pnd;
    vlSelf->__Vdly__regs__DOT__ti_int_pnd = vlSelf->__PVT__regs__DOT__ti_int_pnd;
    vlSelf->__Vdly__regs__DOT__rls_int_pnd = vlSelf->__PVT__regs__DOT__rls_int_pnd;
    vlSelf->__Vdly__regs__DOT__rda_int_pnd = vlSelf->__PVT__regs__DOT__rda_int_pnd;
    vlSelf->__Vdly__regs__DOT__thre_int_pnd = vlSelf->__PVT__regs__DOT__thre_int_pnd;
    __Vdly__regs__DOT__receiver__DOT__counter_b = vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b;
    __Vdly__regs__DOT__block_cnt = vlSelf->__PVT__regs__DOT__block_cnt;
    __Vdly__regs__DOT__counter_t = vlSelf->__PVT__regs__DOT__counter_t;
    __Vdly__regs__DOT__transmitter__DOT__bit_counter 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter;
    __Vdly__regs__DOT__transmitter__DOT__parity_xor 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor;
    __Vdly__regs__DOT__transmitter__DOT__bit_out = vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out;
    __Vdly__regs__DOT__transmitter__DOT__shift_out 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out;
    __Vdly__regs__DOT__transmitter__DOT__counter = vlSelf->__PVT__regs__DOT__transmitter__DOT__counter;
    __Vdly__regs__DOT__tstate = vlSelf->__PVT__regs__DOT__tstate;
    __Vdly__regs__DOT__receiver__DOT__rshift = vlSelf->__PVT__regs__DOT__receiver__DOT__rshift;
    __Vdly__regs__DOT__receiver__DOT__rparity = vlSelf->__PVT__regs__DOT__receiver__DOT__rparity;
    __Vdly__regs__DOT__receiver__DOT__rparity_error 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error;
    __Vdly__regs__DOT__receiver__DOT__rframing_error 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error;
    __Vdly__regs__DOT__receiver__DOT__rparity_xor = vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor;
    __Vdly__regs__DOT__receiver__DOT__rbit_counter 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter;
    __Vdly__regs__DOT__receiver__DOT__rstate = vlSelf->__PVT__regs__DOT__receiver__DOT__rstate;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 0U;
    __Vdly__regs__DOT__dlc = vlSelf->__PVT__regs__DOT__dlc;
    __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
    __Vdly__regs__DOT__rf_count = vlSelf->__PVT__regs__DOT__rf_count;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 = 0U;
    __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 0U;
    __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom 
        = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
    __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
    __Vdly__regs__DOT__tf_count = vlSelf->__PVT__regs__DOT__tf_count;
    __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0 = 0U;
    __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 0U;
    vlSelf->__PVT__regs__DOT__lsr6r = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                       | ((~ (IData)(vlSelf->__PVT__regs__DOT__fifo_write)) 
                                          & ((IData)(vlSelf->__PVT__regs__DOT__lsr6r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr6) 
                                                & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr6_d))))));
    vlSelf->__PVT__regs__DOT__lsr7r = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                       & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                          & ((IData)(vlSelf->__PVT__regs__DOT__lsr7r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr7) 
                                                & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr7_d))))));
    __Vdly__regs__DOT__lsr5r = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                | ((~ (IData)(vlSelf->__PVT__regs__DOT__fifo_write)) 
                                   & ((IData)(vlSelf->__PVT__regs__DOT__lsr5r) 
                                      | ((IData)(vlSelf->__PVT__regs__DOT__lsr5) 
                                         & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr5_d))))));
    vlSelf->__PVT__regs__DOT__lsr4r = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                                & ((IData)(vlSelf->__PVT__regs__DOT__lsr4r) 
                                                   | (((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                                       >> 2U) 
                                                      & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr4_d)))))));
    vlSelf->__PVT__regs__DOT__lsr3r = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                                & ((IData)(vlSelf->__PVT__regs__DOT__lsr3r) 
                                                   | ((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                                      & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr3_d)))))));
    vlSelf->__PVT__regs__DOT__lsr2r = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                                & ((IData)(vlSelf->__PVT__regs__DOT__lsr2r) 
                                                   | (((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                                       >> 1U) 
                                                      & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr2_d)))))));
    vlSelf->__PVT__regs__DOT__lsr0r = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                       & ((~ ((((1U 
                                                 == (IData)(vlSelf->__PVT__regs__DOT__rf_count)) 
                                                & (IData)(vlSelf->__PVT__regs__DOT__rf_pop)) 
                                               & (~ (IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse))) 
                                              | (IData)(vlSelf->__PVT__regs__DOT__rx_reset))) 
                                          & ((IData)(vlSelf->__PVT__regs__DOT__lsr0r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr0) 
                                                & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr0_d))))));
    vlSelf->__Vdly__regs__DOT__ms_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__msr_read)) 
                                                & (((~ (IData)(vlSelf->__PVT__regs__DOT__ms_int_d)) 
                                                    & (IData)(vlSelf->__PVT__regs__DOT__ms_int)) 
                                                   | ((IData)(vlSelf->__PVT__regs__DOT__ms_int_pnd) 
                                                      & ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                                         >> 3U)))));
    vlSelf->__Vdly__regs__DOT__ti_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                             & ((~ (IData)(vlSelf->__PVT__regs__DOT__fifo_read)) 
                                                & (((~ (IData)(vlSelf->__PVT__regs__DOT__ti_int_d)) 
                                                    & (IData)(vlSelf->__PVT__regs__DOT__ti_int)) 
                                                   | ((IData)(vlSelf->__PVT__regs__DOT__ti_int_pnd) 
                                                      & (IData)(vlSelf->__PVT__regs__DOT__ier)))));
    vlSelf->__Vdly__regs__DOT__rls_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                              & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                                 & (((~ (IData)(vlSelf->__PVT__regs__DOT__rls_int_d)) 
                                                     & (IData)(vlSelf->__PVT__regs__DOT__rls_int)) 
                                                    | ((IData)(vlSelf->__PVT__regs__DOT__rls_int_pnd) 
                                                       & ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                                          >> 2U)))));
    vlSelf->__Vdly__regs__DOT__rda_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                              & ((~ 
                                                  (((IData)(vlSelf->__PVT__regs__DOT__rf_count) 
                                                    == (IData)(vlSelf->__PVT__regs__DOT__trigger_level)) 
                                                   & (IData)(vlSelf->__PVT__regs__DOT__fifo_read))) 
                                                 & (((~ (IData)(vlSelf->__PVT__regs__DOT__rda_int_d)) 
                                                     & (IData)(vlSelf->__PVT__regs__DOT__rda_int)) 
                                                    | ((IData)(vlSelf->__PVT__regs__DOT__rda_int_pnd) 
                                                       & (IData)(vlSelf->__PVT__regs__DOT__ier)))));
    vlSelf->__Vdly__regs__DOT__thre_int_pnd = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                               & ((~ 
                                                   ((IData)(vlSelf->__PVT__regs__DOT__fifo_write) 
                                                    | ((IData)(vlSelf->__PVT__regs__DOT__iir_read) 
                                                       & (2U 
                                                          == (IData)(vlSelf->__PVT__regs__DOT__iir))))) 
                                                  & (((~ (IData)(vlSelf->__PVT__regs__DOT__thre_int_d)) 
                                                      & (IData)(vlSelf->__PVT__regs__DOT__thre_int)) 
                                                     | ((IData)(vlSelf->__PVT__regs__DOT__thre_int_pnd) 
                                                        & ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                                           >> 1U)))));
    vlSelf->__PVT__regs__DOT__lsr1r = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                       & ((~ (IData)(vlSelf->__PVT__regs__DOT__lsr_mask)) 
                                          & ((IData)(vlSelf->__PVT__regs__DOT__lsr1r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__rf_overrun) 
                                                & (~ (IData)(vlSelf->__PVT__regs__DOT__lsr1_d))))));
    vlSelf->__PVT__regs__DOT__lsr_mask_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                            & (IData)(vlSelf->__PVT__regs__DOT__lsr_mask_condition));
    vlSelf->__PVT__regs__DOT__srx_pad = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                         || (IData)(vlSelf->__PVT__regs__DOT__i_uart_sync_flops__DOT__flop_0));
    vlSelf->__PVT__wb_interface__DOT__wb_we_is = ((1U 
                                                   & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                                  && (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_m2s_io_we));
    __Vtableidx6 = (((IData)(vlSelf->__PVT__wb_interface__DOT__wb_cyc_is) 
                     << 4U) | (((IData)(vlSelf->__PVT__wb_interface__DOT__wb_stb_is) 
                                << 3U) | (((IData)(vlSelf->__PVT__wb_interface__DOT__wbstate) 
                                           << 1U) | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))));
    vlSelf->__PVT__wb_ack_o = Vtb_top__ConstPool__TABLE_h041249c8_0
        [__Vtableidx6];
    if ((2U & Vtb_top__ConstPool__TABLE_h23f0b570_0
         [__Vtableidx6])) {
        vlSelf->__PVT__wb_interface__DOT__wbstate = 
            Vtb_top__ConstPool__TABLE_h5cb59d4a_0[__Vtableidx6];
    }
    vlSelf->__PVT__wb_interface__DOT__wre = Vtb_top__ConstPool__TABLE_h93faaf49_0
        [__Vtableidx6];
    vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push_q 
        = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
           & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push));
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__unnamedblk1__DOT__i = 0x10U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__unnamedblk1__DOT__i = 0x10U;
        __Vdly__regs__DOT__msi_reset = 1U;
        __Vdly__regs__DOT__msr = 0U;
        vlSelf->__PVT__regs__DOT__msi_reset = __Vdly__regs__DOT__msi_reset;
        vlSelf->__PVT__regs__DOT__msr = __Vdly__regs__DOT__msr;
        __Vdly__regs__DOT__rf_pop = 0U;
        __Vdly__regs__DOT__receiver__DOT__counter_b = 0x9fU;
        __Vdly__regs__DOT__block_cnt = 0U;
        vlSelf->__PVT__regs__DOT__block_cnt = __Vdly__regs__DOT__block_cnt;
        vlSelf->__PVT__regs__DOT__lsr5r = __Vdly__regs__DOT__lsr5r;
        __Vdly__regs__DOT__counter_t = 0x27fU;
        vlSelf->__PVT__regs__DOT__counter_t = __Vdly__regs__DOT__counter_t;
        __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0 = 1U;
    } else {
        if (vlSelf->__PVT__regs__DOT__msi_reset) {
            __Vdly__regs__DOT__msi_reset = 0U;
        } else if (vlSelf->__PVT__regs__DOT__msr_read) {
            __Vdly__regs__DOT__msi_reset = 1U;
        }
        __Vdly__regs__DOT__msr = ((0xf0U & (IData)(__Vdly__regs__DOT__msr)) 
                                  | ((IData)(vlSelf->__PVT__regs__DOT__msi_reset)
                                      ? 0U : (0xfU 
                                              & ((IData)(vlSelf->__PVT__regs__DOT__msr) 
                                                 | (~ (IData)(vlSelf->__PVT__regs__DOT__delayed_modem_signals))))));
        __Vdly__regs__DOT__msr = ((0xfU & (IData)(__Vdly__regs__DOT__msr)) 
                                  | ((0x80U & ((IData)(vlSelf->regs__DOT____VdfgTmp_h704d72b7__0) 
                                               << 7U)) 
                                     | ((0x40U & ((IData)(vlSelf->regs__DOT____VdfgTmp_h704d72b7__0) 
                                                  << 5U)) 
                                        | ((0x20U & 
                                            ((IData)(vlSelf->regs__DOT____VdfgTmp_h704d72b7__0) 
                                             << 3U)) 
                                           | (0x10U 
                                              & ((IData)(vlSelf->regs__DOT____VdfgTmp_h704d72b7__0) 
                                                 << 1U))))));
        vlSelf->__PVT__regs__DOT__msi_reset = __Vdly__regs__DOT__msi_reset;
        vlSelf->__PVT__regs__DOT__msr = __Vdly__regs__DOT__msr;
        if (vlSelf->__PVT__regs__DOT__rf_pop) {
            __Vdly__regs__DOT__rf_pop = 0U;
        } else if ((((IData)(vlSelf->__PVT__re_o) & 
                     (0U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                    & (~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                          >> 7U)))) {
            __Vdly__regs__DOT__rf_pop = 1U;
        }
        if (vlSelf->__PVT__regs__DOT__serial_in) {
            __Vdly__regs__DOT__receiver__DOT__counter_b 
                = (0xffU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value) 
                            >> 2U));
        } else if (((IData)(vlSelf->__PVT__regs__DOT__enable) 
                    & (0U != (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b)))) {
            __Vdly__regs__DOT__receiver__DOT__counter_b 
                = (0xffU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b) 
                            - (IData)(1U)));
        }
        if (((IData)(vlSelf->__PVT__regs__DOT__lsr5r) 
             & (IData)(vlSelf->__PVT__regs__DOT__fifo_write))) {
            __Vdly__regs__DOT__block_cnt = vlSelf->__PVT__regs__DOT__block_value;
        } else if (((IData)(vlSelf->__PVT__regs__DOT__enable) 
                    & (0U != (IData)(vlSelf->__PVT__regs__DOT__block_cnt)))) {
            __Vdly__regs__DOT__block_cnt = (0xffU & 
                                            ((IData)(vlSelf->__PVT__regs__DOT__block_cnt) 
                                             - (IData)(1U)));
        }
        vlSelf->__PVT__regs__DOT__block_cnt = __Vdly__regs__DOT__block_cnt;
        vlSelf->__PVT__regs__DOT__lsr5r = __Vdly__regs__DOT__lsr5r;
        if ((((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
              | (IData)(vlSelf->__PVT__regs__DOT__rf_pop)) 
             | (0U == (IData)(vlSelf->__PVT__regs__DOT__rf_count)))) {
            __Vdly__regs__DOT__counter_t = vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value;
        } else if (((IData)(vlSelf->__PVT__regs__DOT__enable) 
                    & (0U != (IData)(vlSelf->__PVT__regs__DOT__counter_t)))) {
            __Vdly__regs__DOT__counter_t = (0x3ffU 
                                            & ((IData)(vlSelf->__PVT__regs__DOT__counter_t) 
                                               - (IData)(1U)));
        }
        vlSelf->__PVT__regs__DOT__counter_t = __Vdly__regs__DOT__counter_t;
        if (vlSelf->__PVT__regs__DOT__rf_push_pulse) {
            __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 
                = (0xffU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in) 
                            >> 3U));
            __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 = 1U;
            __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16 
                = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
        }
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v0) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[1U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[2U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[3U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[4U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[5U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[6U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[7U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[8U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[9U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xaU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xbU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xcU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xdU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xeU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[0xfU] = 0U;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram[__Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16] 
            = __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram__v16;
    }
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        __Vdly__regs__DOT__dlc = 0U;
        __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top = 0U;
        __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom = 0U;
        __Vdly__regs__DOT__rf_count = 0U;
        __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0 = 1U;
    } else {
        __Vdly__regs__DOT__dlc = (0xffffU & ((1U & 
                                              ((IData)(vlSelf->__PVT__regs__DOT__start_dlc) 
                                               | (~ (IData)(
                                                            (0U 
                                                             != (IData)(vlSelf->__PVT__regs__DOT__dlc))))))
                                              ? ((IData)(vlSelf->__PVT__regs__DOT__dl) 
                                                 - (IData)(1U))
                                              : ((IData)(vlSelf->__PVT__regs__DOT__dlc) 
                                                 - (IData)(1U))));
        if (vlSelf->__PVT__regs__DOT__rx_reset) {
            __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top = 0U;
            __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom = 0U;
            __Vdly__regs__DOT__rf_count = 0U;
            __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16 = 1U;
        } else if ((2U == (((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__rf_pop)))) {
            if ((0x10U > (IData)(vlSelf->__PVT__regs__DOT__rf_count))) {
                __Vdly__regs__DOT__rf_count = (0x1fU 
                                               & ((IData)(1U) 
                                                  + (IData)(vlSelf->__PVT__regs__DOT__rf_count)));
                __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 
                    = (7U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in));
                __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 = 1U;
                __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32 
                    = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
                __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top 
                    = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1;
            }
        } else if ((1U == (((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__rf_pop)))) {
            if ((0U < (IData)(vlSelf->__PVT__regs__DOT__rf_count))) {
                __Vdly__regs__DOT__rf_count = (0x1fU 
                                               & ((IData)(vlSelf->__PVT__regs__DOT__rf_count) 
                                                  - (IData)(1U)));
                __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 = 1U;
                __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33 
                    = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
                __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom 
                    = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom)));
            }
        } else if ((3U == (((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__rf_pop)))) {
            __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom 
                = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom)));
            __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 
                = (7U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in));
            __Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 = 1U;
            __Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34 
                = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
            __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top 
                = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1;
        }
    }
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top 
        = __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v0) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[1U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[2U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[3U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[4U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[5U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[6U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[7U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[8U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[9U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xaU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xbU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xcU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xdU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xeU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xfU] = 0U;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v16) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[1U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[2U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[3U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[4U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[5U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[6U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[7U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[8U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[9U] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xaU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xbU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xcU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xdU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xeU] = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[0xfU] = 0U;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[__Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32] 
            = __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v32;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[__Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v33] = 0U;
    }
    if (__Vdlyvset__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34) {
        vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo[__Vdlyvdim0__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34] 
            = __Vdlyvval__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo__v34;
    }
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom 
        = __Vdly__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0 = 1U;
    } else if (vlSelf->__PVT__regs__DOT__tf_push) {
        __Vdlyvval__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 
            = vlSelf->__PVT__wb_interface__DOT__wb_dat_is;
        __Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 = 1U;
        __Vdlyvdim0__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16 
            = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top;
    }
    if (__Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v0) {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[1U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[2U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[3U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[4U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[5U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[6U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[7U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[8U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[9U] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xaU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xbU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xcU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xdU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xeU] = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[0xfU] = 0U;
    }
    if (__Vdlyvset__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16) {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram[__Vdlyvdim0__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16] 
            = __Vdlyvval__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram__v16;
    }
    vlSelf->__PVT__regs__DOT__lsr6_d = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                        | (IData)(vlSelf->__PVT__regs__DOT__lsr6));
    vlSelf->__PVT__regs__DOT__lsr7_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & (IData)(vlSelf->__PVT__regs__DOT__lsr7));
    vlSelf->__PVT__regs__DOT__lsr5_d = ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                                        | (IData)(vlSelf->__PVT__regs__DOT__lsr5));
    vlSelf->__PVT__regs__DOT__lsr4_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & ((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                           >> 2U));
    vlSelf->__PVT__regs__DOT__lsr3_d = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                              & (IData)(vlSelf->__VdfgTmp_h65700650__0)));
    vlSelf->__PVT__regs__DOT__lsr2_d = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                              & ((IData)(vlSelf->__VdfgTmp_h65700650__0) 
                                                 >> 1U)));
    vlSelf->__PVT__regs__DOT__lsr0_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & (IData)(vlSelf->__PVT__regs__DOT__lsr0));
    vlSelf->__PVT__regs__DOT__ms_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                          & (IData)(vlSelf->__PVT__regs__DOT__ms_int));
    vlSelf->__PVT__regs__DOT__ti_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                          & (IData)(vlSelf->__PVT__regs__DOT__ti_int));
    vlSelf->__PVT__regs__DOT__rls_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                           & (IData)(vlSelf->__PVT__regs__DOT__rls_int));
    vlSelf->__PVT__regs__DOT__rda_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                           & (IData)(vlSelf->__PVT__regs__DOT__rda_int));
    vlSelf->__PVT__regs__DOT__thre_int_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                            & (IData)(vlSelf->__PVT__regs__DOT__thre_int));
    __Vtableidx9 = (((IData)(vlSelf->__PVT__regs__DOT__ms_int_pnd) 
                     << 5U) | (((IData)(vlSelf->__PVT__regs__DOT__thre_int_pnd) 
                                << 4U) | (((IData)(vlSelf->__PVT__regs__DOT__ti_int_pnd) 
                                           << 3U) | 
                                          (((IData)(vlSelf->__PVT__regs__DOT__rda_int) 
                                            << 2U) 
                                           | (((IData)(vlSelf->__PVT__regs__DOT__rls_int_pnd) 
                                               << 1U) 
                                              | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))))));
    vlSelf->__PVT__regs__DOT__iir = Vtb_top__ConstPool__TABLE_h8baa9fa4_0
        [__Vtableidx9];
    vlSelf->__PVT__regs__DOT__lsr1_d = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & (IData)(vlSelf->__PVT__regs__DOT__rf_overrun));
    vlSelf->__PVT__regs__DOT__start_dlc = ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                           && (((IData)(vlSelf->__PVT__we_o) 
                                                & (0U 
                                                   == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                                               && (1U 
                                                   & ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                      >> 7U))));
    vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1 
        = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top)));
    vlSelf->__PVT__regs__DOT__i_uart_sync_flops__DOT__flop_0 
        = (1U & ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) 
                 | (vlSymsp->TOP__tb_top.__PVT__i_gpio 
                    >> 7U)));
    vlSelf->__PVT__wb_interface__DOT__wb_stb_is = (
                                                   (1U 
                                                    & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                                   && (1U 
                                                       & ((IData)(vlSymsp->TOP__tb_top__DUT.wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                                          >> 3U)));
    vlSelf->__PVT__wb_interface__DOT__wb_cyc_is = (
                                                   (1U 
                                                    & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                                   && (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_m2s_io_cyc));
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__wb_dat_o = 0U;
        vlSelf->__PVT__regs__DOT__fcr = 3U;
    } else {
        vlSelf->__PVT__wb_dat_o = vlSelf->__PVT__wb_dat8_o;
        if (((IData)(vlSelf->__PVT__we_o) & (2U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            vlSelf->__PVT__regs__DOT__fcr = (3U & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is) 
                                                   >> 6U));
        }
    }
    __Vtableidx7 = vlSelf->__PVT__regs__DOT__fcr;
    vlSelf->__PVT__regs__DOT__trigger_level = Vtb_top__ConstPool__TABLE_h9e057a56_0
        [__Vtableidx7];
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__scratch = 0U;
        vlSelf->__PVT__regs__DOT__mcr = 0U;
    } else {
        if (((IData)(vlSelf->__PVT__we_o) & (7U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            vlSelf->__PVT__regs__DOT__scratch = vlSelf->__PVT__wb_interface__DOT__wb_dat_is;
        }
        if (((IData)(vlSelf->__PVT__we_o) & (4U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            vlSelf->__PVT__regs__DOT__mcr = (0x1fU 
                                             & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is));
        }
    }
    vlSelf->__VdfgTmp_h65700650__0 = vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo
        [vlSelf->__PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom];
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__overrun = 0U;
        vlSelf->__PVT__regs__DOT__delayed_modem_signals = 0U;
        vlSelf->__PVT__regs__DOT__ier = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top = 0U;
        __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom = 0U;
        __Vdly__regs__DOT__tf_count = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
            = __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
        __Vdly__regs__DOT__receiver__DOT__rstate = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0U;
        __Vdly__regs__DOT__receiver__DOT__rbit_counter = 0U;
        __Vdly__regs__DOT__receiver__DOT__rparity_xor = 0U;
        __Vdly__regs__DOT__receiver__DOT__rframing_error = 0U;
        __Vdly__regs__DOT__receiver__DOT__rparity_error = 0U;
        __Vdly__regs__DOT__receiver__DOT__rparity = 0U;
        __Vdly__regs__DOT__receiver__DOT__rshift = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 0U;
        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in = 0U;
    } else {
        if (((IData)(vlSelf->__PVT__regs__DOT__tx_reset) 
             | (IData)(vlSelf->__PVT__regs__DOT__lsr_mask))) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__overrun = 0U;
        } else if (((IData)(vlSelf->__PVT__regs__DOT__tf_push) 
                    & (0x10U == (IData)(vlSelf->__PVT__regs__DOT__tf_count)))) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__overrun = 1U;
        }
        vlSelf->__PVT__regs__DOT__delayed_modem_signals = 0xfU;
        if (((IData)(vlSelf->__PVT__we_o) & (1U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            if ((1U & (~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                          >> 7U)))) {
                vlSelf->__PVT__regs__DOT__ier = (0xfU 
                                                 & (IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is));
            }
        }
        if (vlSelf->__PVT__regs__DOT__tx_reset) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top = 0U;
            __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom = 0U;
            __Vdly__regs__DOT__tf_count = 0U;
        } else if ((2U == (((IData)(vlSelf->__PVT__regs__DOT__tf_push) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop)))) {
            if ((0x10U > (IData)(vlSelf->__PVT__regs__DOT__tf_count))) {
                __Vdly__regs__DOT__tf_count = (0x1fU 
                                               & ((IData)(1U) 
                                                  + (IData)(vlSelf->__PVT__regs__DOT__tf_count)));
                vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top 
                    = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1;
            }
        } else if ((1U == (((IData)(vlSelf->__PVT__regs__DOT__tf_push) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop)))) {
            if ((0U < (IData)(vlSelf->__PVT__regs__DOT__tf_count))) {
                __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
                    = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom)));
                __Vdly__regs__DOT__tf_count = (0x1fU 
                                               & ((IData)(vlSelf->__PVT__regs__DOT__tf_count) 
                                                  - (IData)(1U)));
            }
        } else if ((3U == (((IData)(vlSelf->__PVT__regs__DOT__tf_push) 
                            << 1U) | (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop)))) {
            __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
                = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom)));
            vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top 
                = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1;
        }
        vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom 
            = __Vdly__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
        if (vlSelf->__PVT__regs__DOT__enable) {
            if ((8U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                if ((4U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    __Vdly__regs__DOT__receiver__DOT__rstate = 0U;
                } else if ((2U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                        __Vdly__regs__DOT__receiver__DOT__rstate = 0U;
                    } else if (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                | (0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b)))) {
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in 
                            = ((0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b))
                                ? 4U : (((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                         << 3U) | (
                                                   ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error) 
                                                    << 1U) 
                                                   | (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error))));
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 1U;
                        __Vdly__regs__DOT__receiver__DOT__rstate = 0U;
                    } else if ((1U & (~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error)))) {
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in 
                            = (((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                << 3U) | (((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error) 
                                           << 1U) | (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error)));
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 1U;
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                        __Vdly__regs__DOT__receiver__DOT__rstate = 1U;
                    }
                } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0) {
                        __Vdly__regs__DOT__receiver__DOT__rstate = 4U;
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                    } else {
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                            = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                    }
                } else {
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                    __Vdly__regs__DOT__receiver__DOT__rparity_xor 
                        = (1U & (VL_REDXOR_8(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                 ^ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity)));
                    __Vdly__regs__DOT__receiver__DOT__rstate = 5U;
                }
            } else if ((4U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                if ((2U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                        if ((0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter))) {
                            if ((8U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                                __Vdly__regs__DOT__receiver__DOT__rstate = 3U;
                            } else {
                                __Vdly__regs__DOT__receiver__DOT__rstate = 4U;
                                __Vdly__regs__DOT__receiver__DOT__rparity_error = 0U;
                            }
                        } else {
                            __Vdly__regs__DOT__receiver__DOT__rbit_counter 
                                = (7U & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter) 
                                         - (IData)(1U)));
                            __Vdly__regs__DOT__receiver__DOT__rstate = 2U;
                        }
                        vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                    } else {
                        __Vdly__regs__DOT__receiver__DOT__rbit_counter 
                            = ((2U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                ? ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                    ? 7U : 6U) : ((1U 
                                                   & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                                   ? 5U
                                                   : 4U));
                        if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0) {
                            __Vdly__regs__DOT__receiver__DOT__rstate = 2U;
                            vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                            __Vdly__regs__DOT__receiver__DOT__rshift = 0U;
                        } else {
                            __Vdly__regs__DOT__receiver__DOT__rstate = 6U;
                            vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                                = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                        }
                    }
                } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    __Vdly__regs__DOT__receiver__DOT__rparity_error 
                        = (1U & ((0x10U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                  ? ((0x20U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                      ? (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity)
                                      : (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor))
                                  : ((0x20U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                      ? (~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity))
                                      : (~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor)))));
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                    __Vdly__regs__DOT__receiver__DOT__rstate = 9U;
                } else {
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7) {
                        __Vdly__regs__DOT__receiver__DOT__rframing_error 
                            = (1U & (~ (IData)(vlSelf->__PVT__regs__DOT__serial_in)));
                        __Vdly__regs__DOT__receiver__DOT__rstate = 0xaU;
                    }
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                }
            } else if ((2U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7) {
                        __Vdly__regs__DOT__receiver__DOT__rparity 
                            = vlSelf->__PVT__regs__DOT__serial_in;
                        __Vdly__regs__DOT__receiver__DOT__rstate = 8U;
                    }
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                } else {
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7) {
                        if ((2U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                            if ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                                __Vdly__regs__DOT__receiver__DOT__rshift 
                                    = (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                        << 7U) | (0x7fU 
                                                  & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                                     >> 1U)));
                            } else {
                                __Vdly__regs__DOT__receiver__DOT__rshift 
                                    = ((0x80U & (IData)(__Vdly__regs__DOT__receiver__DOT__rshift)) 
                                       | (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                           << 6U) | 
                                          (0x3fU & 
                                           ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                            >> 1U))));
                            }
                        } else {
                            __Vdly__regs__DOT__receiver__DOT__rshift 
                                = ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                    ? ((0xc0U & (IData)(__Vdly__regs__DOT__receiver__DOT__rshift)) 
                                       | (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                           << 5U) | 
                                          (0x1fU & 
                                           ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                            >> 1U))))
                                    : ((0xe0U & (IData)(__Vdly__regs__DOT__receiver__DOT__rshift)) 
                                       | (((IData)(vlSelf->__PVT__regs__DOT__serial_in) 
                                           << 4U) | 
                                          (0xfU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rshift) 
                                                   >> 1U)))));
                        }
                    }
                    if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0) {
                        __Vdly__regs__DOT__receiver__DOT__rstate = 7U;
                    }
                    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                        = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
                }
            } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rstate))) {
                vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 0U;
                if (vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7) {
                    __Vdly__regs__DOT__receiver__DOT__rstate 
                        = ((IData)(vlSelf->__PVT__regs__DOT__serial_in)
                            ? 0U : 6U);
                }
                vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 
                    = vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
            } else {
                vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push = 0U;
                vlSelf->__PVT__regs__DOT__receiver__DOT__rf_data_in = 0U;
                vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16 = 0xeU;
                if (((~ (IData)(vlSelf->__PVT__regs__DOT__serial_in)) 
                     & (0U != (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b)))) {
                    __Vdly__regs__DOT__receiver__DOT__rstate = 1U;
                }
            }
        }
    }
    vlSelf->__PVT__regs__DOT__receiver__DOT__rstate 
        = __Vdly__regs__DOT__receiver__DOT__rstate;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rbit_counter 
        = __Vdly__regs__DOT__receiver__DOT__rbit_counter;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_xor 
        = __Vdly__regs__DOT__receiver__DOT__rparity_xor;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rframing_error 
        = __Vdly__regs__DOT__receiver__DOT__rframing_error;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity_error 
        = __Vdly__regs__DOT__receiver__DOT__rparity_error;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rparity 
        = __Vdly__regs__DOT__receiver__DOT__rparity;
    vlSelf->__PVT__regs__DOT__receiver__DOT__rshift 
        = __Vdly__regs__DOT__receiver__DOT__rshift;
    vlSelf->__PVT__regs__DOT__receiver__DOT__counter_b 
        = __Vdly__regs__DOT__receiver__DOT__counter_b;
    vlSelf->__PVT__regs__DOT__thre_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                           >> 1U) & (IData)(vlSelf->__PVT__regs__DOT__lsr5r));
    vlSelf->__PVT__regs__DOT__ms_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                         >> 3U) & (0U 
                                                   != 
                                                   (0xfU 
                                                    & (IData)(vlSelf->__PVT__regs__DOT__msr))));
    vlSelf->__PVT__regs__DOT__rls_int = (((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                          >> 2U) & 
                                         ((IData)(vlSelf->__PVT__regs__DOT__lsr1r) 
                                          | ((IData)(vlSelf->__PVT__regs__DOT__lsr2r) 
                                             | ((IData)(vlSelf->__PVT__regs__DOT__lsr3r) 
                                                | (IData)(vlSelf->__PVT__regs__DOT__lsr4r)))));
    vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1 
        = (0xfU & ((IData)(1U) + (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top)));
    vlSelf->__PVT__regs__DOT__tx_reset = ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                          && (((IData)(vlSelf->__PVT__we_o) 
                                               & (2U 
                                                  == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                                              && (1U 
                                                  & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is) 
                                                     >> 2U))));
    vlSelf->__PVT__regs__DOT__tf_push = ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                         && (((IData)(vlSelf->__PVT__we_o) 
                                              & (0U 
                                                 == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                                             && (1U 
                                                 & (~ 
                                                    ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                     >> 7U)))));
    wb_interface__DOT____VdfgTmp_h0129754c__0 = ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_stb_is) 
                                                 & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_cyc_is) 
                                                    & (IData)(vlSelf->__PVT__wb_interface__DOT__wre)));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_7 
        = (7U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_minus_1 
        = (0xfU & ((IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16) 
                   - (IData)(1U)));
    vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16_eq_0 
        = (0U == (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rcounter16));
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__rf_overrun = 0U;
    } else if (((IData)(vlSelf->__PVT__regs__DOT__rx_reset) 
                | (IData)(vlSelf->__PVT__regs__DOT__lsr_mask))) {
        vlSelf->__PVT__regs__DOT__rf_overrun = 0U;
    } else if ((((IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse) 
                 & (~ (IData)(vlSelf->__PVT__regs__DOT__rf_pop))) 
                & (0x10U == (IData)(vlSelf->__PVT__regs__DOT__rf_count)))) {
        vlSelf->__PVT__regs__DOT__rf_overrun = 1U;
    }
    vlSelf->__PVT__regs__DOT__rf_pop = __Vdly__regs__DOT__rf_pop;
    vlSelf->__PVT__regs__DOT__rf_push_pulse = ((~ (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push_q)) 
                                               & (IData)(vlSelf->__PVT__regs__DOT__receiver__DOT__rf_push));
    vlSelf->__PVT__regs__DOT__rf_count = __Vdly__regs__DOT__rf_count;
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        __Vdly__regs__DOT__tstate = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 1U;
        __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
        __Vdly__regs__DOT__transmitter__DOT__shift_out = 0U;
        __Vdly__regs__DOT__transmitter__DOT__bit_out = 0U;
        __Vdly__regs__DOT__transmitter__DOT__parity_xor = 0U;
        vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 0U;
        __Vdly__regs__DOT__transmitter__DOT__bit_counter = 0U;
    } else if (vlSelf->__PVT__regs__DOT__enable) {
        if ((4U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
            if ((2U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
                __Vdly__regs__DOT__tstate = 0U;
            } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
                vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 1U;
                if ((2U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                    if ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                        __Vdly__regs__DOT__transmitter__DOT__bit_counter = 7U;
                        __Vdly__regs__DOT__transmitter__DOT__parity_xor 
                            = (1U & VL_REDXOR_8(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out));
                    } else {
                        __Vdly__regs__DOT__transmitter__DOT__bit_counter = 6U;
                        __Vdly__regs__DOT__transmitter__DOT__parity_xor 
                            = (1U & VL_REDXOR_32((0x7fU 
                                                  & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out))));
                    }
                } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                    __Vdly__regs__DOT__transmitter__DOT__bit_counter = 5U;
                    __Vdly__regs__DOT__transmitter__DOT__parity_xor 
                        = (1U & VL_REDXOR_32((0x3fU 
                                              & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out))));
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__bit_counter = 4U;
                    __Vdly__regs__DOT__transmitter__DOT__parity_xor 
                        = (1U & VL_REDXOR_32((0x1fU 
                                              & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out))));
                }
                __Vdly__regs__DOT__transmitter__DOT__shift_out 
                    = (0x7fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out) 
                                >> 1U));
                __Vdly__regs__DOT__transmitter__DOT__bit_out 
                    = (1U & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out));
                __Vdly__regs__DOT__tstate = 1U;
            } else {
                if ((0U != (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                    if ((1U == (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                        __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
                        __Vdly__regs__DOT__tstate = 0U;
                    } else {
                        __Vdly__regs__DOT__transmitter__DOT__counter 
                            = (0x1fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter) 
                                        - (IData)(1U)));
                    }
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__counter 
                        = ((0U == (4U & (IData)(vlSelf->__PVT__regs__DOT__lcr)))
                            ? 0xdU : ((4U == (7U & (IData)(vlSelf->__PVT__regs__DOT__lcr)))
                                       ? 0x15U : 0x1dU));
                }
                vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 1U;
            }
        } else if ((2U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
            if ((1U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
                if ((0U != (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                    if ((1U == (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                        __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
                        __Vdly__regs__DOT__tstate = 4U;
                    } else {
                        __Vdly__regs__DOT__transmitter__DOT__counter 
                            = (0x1fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter) 
                                        - (IData)(1U)));
                    }
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__counter = 0xfU;
                }
                vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp 
                    = vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out;
            } else {
                vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp 
                    = vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out;
                if ((0U != (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                    if ((1U == (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                        if ((0U < (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter))) {
                            __Vdly__regs__DOT__transmitter__DOT__bit_counter 
                                = (7U & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter) 
                                         - (IData)(1U)));
                            __Vdly__regs__DOT__transmitter__DOT__shift_out 
                                = ((0x40U & (IData)(__Vdly__regs__DOT__transmitter__DOT__shift_out)) 
                                   | (0x3fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out) 
                                               >> 1U)));
                            __Vdly__regs__DOT__transmitter__DOT__bit_out 
                                = (1U & (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out));
                            __Vdly__regs__DOT__tstate = 2U;
                        } else if ((8U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                            __Vdly__regs__DOT__transmitter__DOT__bit_out 
                                = ((0x10U & (IData)(vlSelf->__PVT__regs__DOT__lcr))
                                    ? ((1U & (~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                                 >> 5U))) 
                                       && (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor))
                                    : ((1U & ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                              >> 5U)) 
                                       || (1U & (~ (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor)))));
                            __Vdly__regs__DOT__tstate = 3U;
                        } else {
                            __Vdly__regs__DOT__tstate = 4U;
                        }
                        __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
                    } else {
                        __Vdly__regs__DOT__transmitter__DOT__counter 
                            = (0x1fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter) 
                                        - (IData)(1U)));
                    }
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__counter = 0xfU;
                }
            }
        } else if ((1U & (IData)(vlSelf->__PVT__regs__DOT__tstate))) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 0U;
            if ((0U != (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                if ((1U == (IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter))) {
                    __Vdly__regs__DOT__transmitter__DOT__counter = 0U;
                    __Vdly__regs__DOT__tstate = 2U;
                } else {
                    __Vdly__regs__DOT__transmitter__DOT__counter 
                        = (0x1fU & ((IData)(vlSelf->__PVT__regs__DOT__transmitter__DOT__counter) 
                                    - (IData)(1U)));
                }
            } else {
                __Vdly__regs__DOT__transmitter__DOT__counter = 0xfU;
            }
            vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 0U;
        } else if ((0U != (IData)(vlSelf->__PVT__regs__DOT__tf_count))) {
            vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 0U;
            vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 1U;
            __Vdly__regs__DOT__tstate = 5U;
        } else {
            __Vdly__regs__DOT__tstate = 0U;
            vlSelf->__PVT__regs__DOT__transmitter__DOT__stx_o_tmp = 1U;
        }
    } else {
        vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_pop = 0U;
    }
    vlSelf->__PVT__regs__DOT__transmitter__DOT__counter 
        = __Vdly__regs__DOT__transmitter__DOT__counter;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__shift_out 
        = __Vdly__regs__DOT__transmitter__DOT__shift_out;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_out 
        = __Vdly__regs__DOT__transmitter__DOT__bit_out;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__parity_xor 
        = __Vdly__regs__DOT__transmitter__DOT__parity_xor;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__bit_counter 
        = __Vdly__regs__DOT__transmitter__DOT__bit_counter;
    vlSelf->__PVT__regs__DOT__transmitter__DOT__tf_data_out 
        = vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram
        [vlSelf->__PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom];
    vlSelf->__PVT__regs__DOT__tstate = __Vdly__regs__DOT__tstate;
    vlSelf->__PVT__regs__DOT__tf_count = __Vdly__regs__DOT__tf_count;
    vlSelf->__PVT__re_o = ((~ (IData)(vlSelf->__PVT__wb_interface__DOT__wb_we_is)) 
                           & (IData)(wb_interface__DOT____VdfgTmp_h0129754c__0));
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
    vlSelf->__PVT__regs__DOT__lsr0 = ((0U == (IData)(vlSelf->__PVT__regs__DOT__rf_count)) 
                                      & (IData)(vlSelf->__PVT__regs__DOT__rf_push_pulse));
    vlSelf->__PVT__regs__DOT__rda_int = ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                         & ((IData)(vlSelf->__PVT__regs__DOT__rf_count) 
                                            >= (IData)(vlSelf->__PVT__regs__DOT__trigger_level)));
    vlSelf->__PVT__regs__DOT__ti_int = ((IData)(vlSelf->__PVT__regs__DOT__ier) 
                                        & ((0U == (IData)(vlSelf->__PVT__regs__DOT__counter_t)) 
                                           & (0U != (IData)(vlSelf->__PVT__regs__DOT__rf_count))));
    vlSelf->__PVT__regs__DOT__rx_reset = ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst))) 
                                          && (((IData)(vlSelf->__PVT__we_o) 
                                               & (2U 
                                                  == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))) 
                                              && (1U 
                                                  & ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is) 
                                                     >> 1U))));
    vlSelf->__PVT__regs__DOT__lsr5 = ((~ (IData)((0U 
                                                  != (IData)(vlSelf->__PVT__regs__DOT__block_cnt)))) 
                                      & (0U == (IData)(vlSelf->__PVT__regs__DOT__tf_count)));
    vlSelf->__PVT__regs__DOT__enable = ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                        & ((0U != (IData)(vlSelf->__PVT__regs__DOT__dl)) 
                                           & (~ (IData)(
                                                        (0U 
                                                         != (IData)(vlSelf->__PVT__regs__DOT__dlc))))));
    if (vlSymsp->TOP__tb_top__DUT.__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__regs__DOT__dl = (0xffU & (IData)(vlSelf->__PVT__regs__DOT__dl));
        vlSelf->__PVT__regs__DOT__dl = (0xff00U & (IData)(vlSelf->__PVT__regs__DOT__dl));
        vlSelf->__PVT__regs__DOT__lcr = 3U;
        vlSelf->__PVT__wb_interface__DOT__wb_dat_is = 0U;
        vlSelf->__PVT__wb_interface__DOT__wb_adr_is = 0U;
    } else {
        if (((IData)(vlSelf->__PVT__we_o) & (1U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            if ((0x80U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                vlSelf->__PVT__regs__DOT__dl = ((0xffU 
                                                 & (IData)(vlSelf->__PVT__regs__DOT__dl)) 
                                                | ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is) 
                                                   << 8U));
            }
        }
        if (((IData)(vlSelf->__PVT__we_o) & (0U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            if ((0x80U & (IData)(vlSelf->__PVT__regs__DOT__lcr))) {
                vlSelf->__PVT__regs__DOT__dl = ((0xff00U 
                                                 & (IData)(vlSelf->__PVT__regs__DOT__dl)) 
                                                | (IData)(vlSelf->__PVT__wb_interface__DOT__wb_dat_is));
            }
        }
        if (((IData)(vlSelf->__PVT__we_o) & (3U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is)))) {
            vlSelf->__PVT__regs__DOT__lcr = vlSelf->__PVT__wb_interface__DOT__wb_dat_is;
        }
        vlSelf->__PVT__wb_interface__DOT__wb_dat_is 
            = (0xffU & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_m2s_io_dat));
        vlSelf->__PVT__wb_interface__DOT__wb_adr_is 
            = (7U & (vlSymsp->TOP__tb_top__DUT.__PVT__wb_m2s_io_adr 
                     >> 2U));
    }
    vlSelf->__PVT__regs__DOT__lsr6 = ((IData)(vlSelf->__PVT__regs__DOT__lsr5) 
                                      & (0U == (IData)(vlSelf->__PVT__regs__DOT__tstate)));
    vlSelf->__PVT__regs__DOT__dlc = __Vdly__regs__DOT__dlc;
    vlSelf->__PVT__we_o = ((IData)(vlSelf->__PVT__wb_interface__DOT__wb_we_is) 
                           & (IData)(wb_interface__DOT____VdfgTmp_h0129754c__0));
    __Vtableidx8 = vlSelf->__PVT__regs__DOT__lcr;
    vlSelf->__PVT__regs__DOT__block_value = Vtb_top__ConstPool__TABLE_hc0dde5b8_0
        [__Vtableidx8];
    __Vtableidx10 = vlSelf->__PVT__regs__DOT__lcr;
    vlSelf->__PVT__regs__DOT__receiver__DOT__toc_value 
        = Vtb_top__ConstPool__TABLE_h13b579b2_0[__Vtableidx10];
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
    vlSelf->__PVT__regs__DOT__lsr_mask_condition = 
        ((IData)(vlSelf->__PVT__re_o) & ((~ ((IData)(vlSelf->__PVT__regs__DOT__lcr) 
                                             >> 7U)) 
                                         & (5U == (IData)(vlSelf->__PVT__wb_interface__DOT__wb_adr_is))));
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
}
