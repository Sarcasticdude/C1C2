// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_UART_TOP_H_
#define VERILATED_VTB_TOP_UART_TOP_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_uart_top final : public VerilatedModule {
  public:

    // DESIGN SPECIFIC STATE
    // Anonymous structures to workaround compiler member-count bugs
    struct {
        VL_IN8(__PVT__wb_clk_i,0,0);
        VL_IN8(__PVT__wb_rst_i,0,0);
        CData/*0:0*/ __PVT__re_o;
        VL_IN8(__PVT__wb_adr_i,2,0);
        VL_IN8(__PVT__wb_dat_i,7,0);
        VL_OUT8(__PVT__wb_dat_o,7,0);
        VL_IN8(__PVT__wb_we_i,0,0);
        VL_IN8(__PVT__wb_stb_i,0,0);
        VL_IN8(__PVT__wb_cyc_i,0,0);
        VL_OUT8(__PVT__wb_ack_o,0,0);
        VL_OUT8(__PVT__int_o,0,0);
        VL_OUT8(__PVT__stx_pad_o,0,0);
        VL_IN8(__PVT__srx_pad_i,0,0);
        VL_OUT8(__PVT__rts_pad_o,0,0);
        VL_IN8(__PVT__cts_pad_i,0,0);
        VL_OUT8(__PVT__dtr_pad_o,0,0);
        VL_IN8(__PVT__dsr_pad_i,0,0);
        VL_IN8(__PVT__ri_pad_i,0,0);
        VL_IN8(__PVT__dcd_pad_i,0,0);
        CData/*7:0*/ __PVT__wb_dat8_o;
        CData/*0:0*/ __PVT__we_o;
        CData/*7:0*/ __PVT__wb_interface__DOT__wb_dat_is;
        CData/*2:0*/ __PVT__wb_interface__DOT__wb_adr_is;
        CData/*0:0*/ __PVT__wb_interface__DOT__wb_we_is;
        CData/*0:0*/ __PVT__wb_interface__DOT__wb_cyc_is;
        CData/*0:0*/ __PVT__wb_interface__DOT__wb_stb_is;
        CData/*0:0*/ __PVT__wb_interface__DOT__wre;
        CData/*1:0*/ __PVT__wb_interface__DOT__wbstate;
        CData/*0:0*/ __PVT__regs__DOT__enable;
        CData/*0:0*/ __PVT__regs__DOT__srx_pad;
        CData/*3:0*/ __PVT__regs__DOT__ier;
        CData/*3:0*/ __PVT__regs__DOT__iir;
        CData/*1:0*/ __PVT__regs__DOT__fcr;
        CData/*4:0*/ __PVT__regs__DOT__mcr;
        CData/*7:0*/ __PVT__regs__DOT__lcr;
        CData/*7:0*/ __PVT__regs__DOT__msr;
        CData/*7:0*/ __PVT__regs__DOT__scratch;
        CData/*0:0*/ __PVT__regs__DOT__start_dlc;
        CData/*0:0*/ __PVT__regs__DOT__lsr_mask_d;
        CData/*0:0*/ __PVT__regs__DOT__msi_reset;
        CData/*3:0*/ __PVT__regs__DOT__trigger_level;
        CData/*0:0*/ __PVT__regs__DOT__rx_reset;
        CData/*0:0*/ __PVT__regs__DOT__tx_reset;
        CData/*0:0*/ __PVT__regs__DOT__lsr0;
        CData/*0:0*/ __PVT__regs__DOT__lsr5;
        CData/*0:0*/ __PVT__regs__DOT__lsr6;
        CData/*0:0*/ __PVT__regs__DOT__lsr7;
        CData/*0:0*/ __PVT__regs__DOT__lsr0r;
        CData/*0:0*/ __PVT__regs__DOT__lsr1r;
        CData/*0:0*/ __PVT__regs__DOT__lsr2r;
        CData/*0:0*/ __PVT__regs__DOT__lsr3r;
        CData/*0:0*/ __PVT__regs__DOT__lsr4r;
        CData/*0:0*/ __PVT__regs__DOT__lsr5r;
        CData/*0:0*/ __PVT__regs__DOT__lsr6r;
        CData/*0:0*/ __PVT__regs__DOT__lsr7r;
        CData/*0:0*/ __PVT__regs__DOT__lsr_mask;
        CData/*0:0*/ __PVT__regs__DOT__rls_int;
        CData/*0:0*/ __PVT__regs__DOT__rda_int;
        CData/*0:0*/ __PVT__regs__DOT__ti_int;
        CData/*0:0*/ __PVT__regs__DOT__thre_int;
        CData/*0:0*/ __PVT__regs__DOT__ms_int;
        CData/*0:0*/ __PVT__regs__DOT__tf_push;
        CData/*0:0*/ __PVT__regs__DOT__rf_pop;
        CData/*0:0*/ __PVT__regs__DOT__rf_overrun;
    };
    struct {
        CData/*0:0*/ __PVT__regs__DOT__rf_push_pulse;
        CData/*4:0*/ __PVT__regs__DOT__rf_count;
        CData/*4:0*/ __PVT__regs__DOT__tf_count;
        CData/*2:0*/ __PVT__regs__DOT__tstate;
        CData/*7:0*/ __PVT__regs__DOT__block_cnt;
        CData/*7:0*/ __PVT__regs__DOT__block_value;
        CData/*0:0*/ __PVT__regs__DOT__serial_out;
        CData/*0:0*/ __PVT__regs__DOT__serial_in;
        CData/*0:0*/ __PVT__regs__DOT__lsr_mask_condition;
        CData/*0:0*/ __PVT__regs__DOT__iir_read;
        CData/*0:0*/ __PVT__regs__DOT__msr_read;
        CData/*0:0*/ __PVT__regs__DOT__fifo_read;
        CData/*0:0*/ __PVT__regs__DOT__fifo_write;
        CData/*3:0*/ __PVT__regs__DOT__delayed_modem_signals;
        CData/*0:0*/ __PVT__regs__DOT__lsr0_d;
        CData/*0:0*/ __PVT__regs__DOT__lsr1_d;
        CData/*0:0*/ __PVT__regs__DOT__lsr2_d;
        CData/*0:0*/ __PVT__regs__DOT__lsr3_d;
        CData/*0:0*/ __PVT__regs__DOT__lsr4_d;
        CData/*0:0*/ __PVT__regs__DOT__lsr5_d;
        CData/*0:0*/ __PVT__regs__DOT__lsr6_d;
        CData/*0:0*/ __PVT__regs__DOT__lsr7_d;
        CData/*0:0*/ __PVT__regs__DOT__rls_int_d;
        CData/*0:0*/ __PVT__regs__DOT__thre_int_d;
        CData/*0:0*/ __PVT__regs__DOT__ms_int_d;
        CData/*0:0*/ __PVT__regs__DOT__ti_int_d;
        CData/*0:0*/ __PVT__regs__DOT__rda_int_d;
        CData/*0:0*/ __PVT__regs__DOT__rls_int_pnd;
        CData/*0:0*/ __PVT__regs__DOT__rda_int_pnd;
        CData/*0:0*/ __PVT__regs__DOT__thre_int_pnd;
        CData/*0:0*/ __PVT__regs__DOT__ms_int_pnd;
        CData/*0:0*/ __PVT__regs__DOT__ti_int_pnd;
        CData/*0:0*/ regs__DOT____VdfgTmp_h75460ee5__0;
        CData/*3:0*/ regs__DOT____VdfgTmp_h704d72b7__0;
        CData/*4:0*/ __PVT__regs__DOT__transmitter__DOT__counter;
        CData/*2:0*/ __PVT__regs__DOT__transmitter__DOT__bit_counter;
        CData/*6:0*/ __PVT__regs__DOT__transmitter__DOT__shift_out;
        CData/*0:0*/ __PVT__regs__DOT__transmitter__DOT__stx_o_tmp;
        CData/*0:0*/ __PVT__regs__DOT__transmitter__DOT__parity_xor;
        CData/*0:0*/ __PVT__regs__DOT__transmitter__DOT__tf_pop;
        CData/*0:0*/ __PVT__regs__DOT__transmitter__DOT__bit_out;
        CData/*7:0*/ __PVT__regs__DOT__transmitter__DOT__tf_data_out;
        CData/*3:0*/ __PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top;
        CData/*3:0*/ __PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__bottom;
        CData/*0:0*/ __PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__overrun;
        CData/*3:0*/ __PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__top_plus_1;
        CData/*0:0*/ __PVT__regs__DOT__i_uart_sync_flops__DOT__flop_0;
        CData/*3:0*/ __PVT__regs__DOT__receiver__DOT__rstate;
        CData/*3:0*/ __PVT__regs__DOT__receiver__DOT__rcounter16;
        CData/*2:0*/ __PVT__regs__DOT__receiver__DOT__rbit_counter;
        CData/*7:0*/ __PVT__regs__DOT__receiver__DOT__rshift;
        CData/*0:0*/ __PVT__regs__DOT__receiver__DOT__rparity;
        CData/*0:0*/ __PVT__regs__DOT__receiver__DOT__rparity_error;
        CData/*0:0*/ __PVT__regs__DOT__receiver__DOT__rframing_error;
        CData/*0:0*/ __PVT__regs__DOT__receiver__DOT__rparity_xor;
        CData/*7:0*/ __PVT__regs__DOT__receiver__DOT__counter_b;
        CData/*0:0*/ __PVT__regs__DOT__receiver__DOT__rf_push_q;
        CData/*0:0*/ __PVT__regs__DOT__receiver__DOT__rf_push;
        CData/*0:0*/ __PVT__regs__DOT__receiver__DOT__rcounter16_eq_7;
        CData/*0:0*/ __PVT__regs__DOT__receiver__DOT__rcounter16_eq_0;
        CData/*3:0*/ __PVT__regs__DOT__receiver__DOT__rcounter16_minus_1;
        CData/*3:0*/ __PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top;
        CData/*3:0*/ __PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__bottom;
        CData/*3:0*/ __PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__top_plus_1;
    };
    struct {
        CData/*2:0*/ __VdfgTmp_h65700650__0;
        CData/*0:0*/ __Vdly__regs__DOT__rls_int_pnd;
        CData/*0:0*/ __Vdly__regs__DOT__rda_int_pnd;
        CData/*0:0*/ __Vdly__regs__DOT__thre_int_pnd;
        CData/*0:0*/ __Vdly__regs__DOT__ms_int_pnd;
        CData/*0:0*/ __Vdly__regs__DOT__ti_int_pnd;
        SData/*15:0*/ __PVT__regs__DOT__dl;
        SData/*15:0*/ __PVT__regs__DOT__dlc;
        SData/*9:0*/ __PVT__regs__DOT__counter_t;
        SData/*10:0*/ __PVT__regs__DOT__receiver__DOT__rf_data_in;
        SData/*9:0*/ __PVT__regs__DOT__receiver__DOT__toc_value;
        IData/*31:0*/ __PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__unnamedblk1__DOT__i;
        IData/*31:0*/ __PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__unnamedblk1__DOT__i;
        VlUnpacked<CData/*7:0*/, 16> __PVT__regs__DOT__transmitter__DOT__fifo_tx__DOT__tfifo__DOT__ram;
        VlUnpacked<CData/*2:0*/, 16> __PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__fifo;
        VlUnpacked<CData/*7:0*/, 16> __PVT__regs__DOT__receiver__DOT__fifo_rx__DOT__rfifo__DOT__ram;
    };

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_uart_top(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_uart_top();
    VL_UNCOPYABLE(Vtb_top_uart_top);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
