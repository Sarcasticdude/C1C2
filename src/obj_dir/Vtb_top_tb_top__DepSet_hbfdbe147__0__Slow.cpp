// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_tb_top.h"

VL_ATTR_COLD void Vtb_top_tb_top___eval_final__TOP__tb_top(Vtb_top_tb_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+      Vtb_top_tb_top___eval_final__TOP__tb_top\n"); );
    // Body
    VL_FCLOSE_I(vlSelf->__PVT__core_logger_inst__DOT__fh); }

VL_ATTR_COLD void Vtb_top_tb_top___ctor_var_reset(Vtb_top_tb_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+      Vtb_top_tb_top___ctor_var_reset\n"); );
    // Body
    vlSelf->__PVT__CLK_PAD = VL_RAND_RESET_I(1);
    vlSelf->__PVT__RESET_N_PAD = VL_RAND_RESET_I(1);
    vlSelf->__PVT__I_UART_RX_PAD = VL_RAND_RESET_I(1);
    vlSelf->__PVT__IO_DATA_PAD = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__I_TMS_PAD = VL_RAND_RESET_I(1);
    vlSelf->__PVT__I_TDI_PAD = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VDD_LEFT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VDD_RIGHT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VDD_TOP = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VDD_BOTTOM = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VSS_LEFT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VSS_RIGHT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VSS_TOP = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VSS_BOTTOM = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VDDPST_LEFT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VDDPST_RIGHT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VDDPST_TOP = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VDDPST_BOTTOM = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VSSPST_LEFT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VSSPST_RIGHT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VSSPST_TOP = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VSSPST_BOTTOM = VL_RAND_RESET_I(1);
    for (int __Vi0 = 0; __Vi0 < 32768; ++__Vi0) {
        vlSelf->__PVT__initial_imem[__Vi0] = 0;
    }
    for (int __Vi0 = 0; __Vi0 < 32768; ++__Vi0) {
        vlSelf->__PVT__initial_dmem[__Vi0] = 0;
    }
    vlSelf->__PVT__i_gpio = VL_RAND_RESET_I(32);
    vlSelf->__PVT__byte_received = VL_RAND_RESET_I(8);
    vlSelf->__PVT__unnamedblk1__DOT__i = 0;
    vlSelf->__PVT__unnamedblk2__DOT__i = 0;
    vlSelf->__PVT__unnamedblk3__DOT__i = 0;
    vlSelf->__PVT__unnamedblk4__DOT__a = 0;
    vlSelf->__PVT__unnamedblk5__DOT__timeout_cnt = VL_RAND_RESET_I(32);
    vlSelf->__PVT__unnamedblk6__DOT__i = 0;
    vlSelf->__PVT__unnamedblk7__DOT__i = 0;
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rs3_addr_t = VL_RAND_RESET_I(5);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rs3_rdata_t = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_mem_rmask = VL_RAND_RESET_I(4);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_mem_wmask = VL_RAND_RESET_I(4);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_insn = VL_RAND_RESET_I(32);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rs1_addr = VL_RAND_RESET_I(5);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rs2_addr = VL_RAND_RESET_I(5);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rs3_addr = VL_RAND_RESET_I(5);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rs1_rdata = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rs2_rdata = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rs3_rdata = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rd_addr = VL_RAND_RESET_I(5);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_rd_wdata = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_pc_rdata = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__tracer_inst__DOT__rvfi_pc_wdata = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__tracer_inst__DOT__file_handle = 0;
    vlSelf->__PVT__tracer_inst__DOT__cycle = 0;
    vlSelf->__PVT__tracer_inst__DOT__insn_is_compressed = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tracer_inst__DOT__data_accessed = VL_RAND_RESET_I(5);
    vlSelf->__PVT__tracer_inst__DOT__rs1_float = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tracer_inst__DOT__rs2_float = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tracer_inst__DOT__rs3_float = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tracer_inst__DOT__rd_float = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tracer_inst__DOT__i = 0;
    vlSelf->__PVT__core_logger_inst__DOT__fh = 0;
}
