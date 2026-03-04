// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_TB_TOP_H_
#define VERILATED_VTB_TOP_TB_TOP_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"
class Vtb_top_soc_top__Pz1_D1000_I4000;


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_tb_top final : public VerilatedModule {
  public:
    // CELLS
    Vtb_top_soc_top__Pz1_D1000_I4000* DUT;

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__CLK_PAD;
    CData/*0:0*/ __PVT__RESET_N_PAD;
    CData/*0:0*/ __PVT__I_UART_RX_PAD;
    CData/*0:0*/ __PVT__I_TMS_PAD;
    CData/*0:0*/ __PVT__I_TDI_PAD;
    CData/*0:0*/ __PVT__VDD_LEFT;
    CData/*0:0*/ __PVT__VDD_RIGHT;
    CData/*0:0*/ __PVT__VDD_TOP;
    CData/*0:0*/ __PVT__VDD_BOTTOM;
    CData/*0:0*/ __PVT__VSS_LEFT;
    CData/*0:0*/ __PVT__VSS_RIGHT;
    CData/*0:0*/ __PVT__VSS_TOP;
    CData/*0:0*/ __PVT__VSS_BOTTOM;
    CData/*0:0*/ __PVT__VDDPST_LEFT;
    CData/*0:0*/ __PVT__VDDPST_RIGHT;
    CData/*0:0*/ __PVT__VDDPST_TOP;
    CData/*0:0*/ __PVT__VDDPST_BOTTOM;
    CData/*0:0*/ __PVT__VSSPST_LEFT;
    CData/*0:0*/ __PVT__VSSPST_RIGHT;
    CData/*0:0*/ __PVT__VSSPST_TOP;
    CData/*0:0*/ __PVT__VSSPST_BOTTOM;
    CData/*7:0*/ __PVT__byte_received;
    CData/*4:0*/ __PVT__tracer_inst__DOT__rvfi_rs3_addr_t;
    CData/*3:0*/ __PVT__tracer_inst__DOT__rvfi_mem_rmask;
    CData/*3:0*/ __PVT__tracer_inst__DOT__rvfi_mem_wmask;
    CData/*4:0*/ __PVT__tracer_inst__DOT__rvfi_rs1_addr;
    CData/*4:0*/ __PVT__tracer_inst__DOT__rvfi_rs2_addr;
    CData/*4:0*/ __PVT__tracer_inst__DOT__rvfi_rs3_addr;
    CData/*4:0*/ __PVT__tracer_inst__DOT__rvfi_rd_addr;
    CData/*0:0*/ __PVT__tracer_inst__DOT__insn_is_compressed;
    CData/*4:0*/ __PVT__tracer_inst__DOT__data_accessed;
    CData/*0:0*/ __PVT__tracer_inst__DOT__rs1_float;
    CData/*0:0*/ __PVT__tracer_inst__DOT__rs2_float;
    CData/*0:0*/ __PVT__tracer_inst__DOT__rs3_float;
    CData/*0:0*/ __PVT__tracer_inst__DOT__rd_float;
    IData/*31:0*/ __PVT__i_gpio;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__i;
    IData/*31:0*/ __PVT__unnamedblk2__DOT__i;
    IData/*31:0*/ __PVT__unnamedblk3__DOT__i;
    IData/*31:0*/ __PVT__unnamedblk4__DOT__a;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__timeout_cnt;
    IData/*31:0*/ __PVT__unnamedblk6__DOT__i;
    IData/*31:0*/ __PVT__unnamedblk7__DOT__i;
    IData/*31:0*/ __PVT__tracer_inst__DOT__rvfi_insn;
    IData/*31:0*/ __PVT__tracer_inst__DOT__file_handle;
    IData/*31:0*/ __PVT__tracer_inst__DOT__cycle;
    IData/*31:0*/ __PVT__tracer_inst__DOT__i;
    IData/*31:0*/ __PVT__core_logger_inst__DOT__fh;
    QData/*63:0*/ __PVT__IO_DATA_PAD;
    QData/*63:0*/ __PVT__tracer_inst__DOT__rvfi_rs3_rdata_t;
    QData/*63:0*/ __PVT__tracer_inst__DOT__rvfi_rs1_rdata;
    QData/*63:0*/ __PVT__tracer_inst__DOT__rvfi_rs2_rdata;
    QData/*63:0*/ __PVT__tracer_inst__DOT__rvfi_rs3_rdata;
    QData/*63:0*/ __PVT__tracer_inst__DOT__rvfi_rd_wdata;
    QData/*63:0*/ __PVT__tracer_inst__DOT__rvfi_pc_rdata;
    QData/*63:0*/ __PVT__tracer_inst__DOT__rvfi_pc_wdata;
    VlUnpacked<CData/*7:0*/, 32768> __PVT__initial_imem;
    VlUnpacked<CData/*7:0*/, 32768> __PVT__initial_dmem;
    std::string __PVT__tracer_inst__DOT__file_name;
    std::string __PVT__tracer_inst__DOT__decoded_str;

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_tb_top(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_tb_top();
    VL_UNCOPYABLE(Vtb_top_tb_top);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
