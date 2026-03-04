// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_tb_top.h"

VL_ATTR_COLD void Vtb_top_tb_top___eval_initial__TOP__tb_top(Vtb_top_tb_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+      Vtb_top_tb_top___eval_initial__TOP__tb_top\n"); );
    // Init
    VlWide<6>/*191:0*/ __Vtemp_1;
    VlWide<6>/*191:0*/ __Vtemp_2;
    VlWide<3>/*95:0*/ __Vtemp_6;
    VlWide<3>/*95:0*/ __Vtemp_7;
    // Body
    vlSymsp->TOP__tb_top__DUT.__PVT__tck_i = 0U;
    vlSelf->__PVT__CLK_PAD = 0U;
    __Vtemp_1[0U] = 0x2e686578U;
    __Vtemp_1[1U] = 0x74746564U;
    __Vtemp_1[2U] = 0x6f726d61U;
    __Vtemp_1[3U] = 0x73745f66U;
    __Vtemp_1[4U] = 0x622f696eU;
    __Vtemp_1[5U] = 0x74U;
    VL_READMEM_N(true, 8, 32768, 0, VL_CVT_PACK_STR_NW(6, __Vtemp_1)
                 ,  &(vlSelf->__PVT__initial_imem), 0
                 , ~0ULL);
    __Vtemp_2[0U] = 0x2e686578U;
    __Vtemp_2[1U] = 0x74746564U;
    __Vtemp_2[2U] = 0x6f726d61U;
    __Vtemp_2[3U] = 0x74615f66U;
    __Vtemp_2[4U] = 0x622f6461U;
    __Vtemp_2[5U] = 0x74U;
    VL_READMEM_N(true, 8, 32768, 0, VL_CVT_PACK_STR_NW(6, __Vtemp_2)
                 ,  &(vlSelf->__PVT__initial_dmem), 0
                 , ~0ULL);
    vlSelf->__PVT__unnamedblk1__DOT__i = 0U;
    while (VL_GTS_III(32, 0x10000U, vlSelf->__PVT__unnamedblk1__DOT__i)) {
        vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem[(0xffffU 
                                                                       & vlSelf->__PVT__unnamedblk1__DOT__i)] = 0U;
        vlSelf->__PVT__unnamedblk1__DOT__i = ((IData)(1U) 
                                              + vlSelf->__PVT__unnamedblk1__DOT__i);
    }
    vlSelf->__PVT__unnamedblk2__DOT__i = 0U;
    while (VL_GTS_III(32, 0x8000U, vlSelf->__PVT__unnamedblk2__DOT__i)) {
        vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem[(0xffffU 
                                                                       & vlSelf->__PVT__unnamedblk2__DOT__i)] 
            = vlSelf->__PVT__initial_imem[(0x7fffU 
                                           & vlSelf->__PVT__unnamedblk2__DOT__i)];
        vlSelf->__PVT__unnamedblk2__DOT__i = ((IData)(1U) 
                                              + vlSelf->__PVT__unnamedblk2__DOT__i);
    }
    vlSelf->__PVT__unnamedblk3__DOT__i = 0U;
    while (VL_GTS_III(32, 0x8000U, vlSelf->__PVT__unnamedblk3__DOT__i)) {
        vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem[(0xffffU 
                                                                       & ((IData)(0x8000U) 
                                                                          + vlSelf->__PVT__unnamedblk3__DOT__i))] 
            = vlSelf->__PVT__initial_dmem[(0x7fffU 
                                           & vlSelf->__PVT__unnamedblk3__DOT__i)];
        vlSelf->__PVT__unnamedblk3__DOT__i = ((IData)(1U) 
                                              + vlSelf->__PVT__unnamedblk3__DOT__i);
    }
    VL_WRITEF("MEM[          0] = %x\nMEM[          1] = %x\nMEM[          2] = %x\nMEM[          3] = %x\nMEM[          4] = %x\nMEM[          5] = %x\nMEM[          6] = %x\nMEM[          7] = %x\nMEM[          8] = %x\nMEM[          9] = %x\nMEM[         10] = %x\nMEM[         11] = %x\nMEM[         12] = %x\nMEM[         13] = %x\nMEM[         14] = %x\nMEM[         15] = %x\nMEM[         16] = %x\nMEM[         17] = %x\nMEM[         18] = %x\nMEM[         19] = %x\nMEM[         20] = %x\nMEM[         21] = %x\n",
              8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [1U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [2U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [3U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [4U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [5U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [6U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [7U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [8U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [9U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0xaU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0xbU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0xcU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0xdU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0xeU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0xfU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x10U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x11U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x12U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x13U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x14U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x15U]);
    VL_WRITEF("MEM[         22] = %x\nMEM[         23] = %x\nMEM[         24] = %x\nMEM[         25] = %x\nMEM[         26] = %x\nMEM[         27] = %x\nMEM[         28] = %x\nMEM[         29] = %x\nMEM[         30] = %x\nMEM[         31] = %x\nMEM[         32] = %x\nMEM[         33] = %x\nMEM[         34] = %x\nMEM[         35] = %x\nMEM[         36] = %x\nMEM[         37] = %x\nMEM[         38] = %x\nMEM[         39] = %x\nMEM[         40] = %x\nMEM[         41] = %x\nMEM[         42] = %x\nMEM[         43] = %x\n",
              8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x16U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x17U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x18U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x19U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x1aU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x1bU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x1cU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x1dU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x1eU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x1fU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x20U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x21U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x22U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x23U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x24U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x25U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x26U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x27U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x28U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x29U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x2aU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x2bU]);
    VL_WRITEF("MEM[         44] = %x\nMEM[         45] = %x\nMEM[         46] = %x\nMEM[         47] = %x\nMEM[         48] = %x\nMEM[         49] = %x\nMEM[         50] = %x\nMEM[         51] = %x\nMEM[         52] = %x\nMEM[         53] = %x\nMEM[         54] = %x\n",
              8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x2cU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x2dU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x2eU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x2fU],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x30U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x31U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x32U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x33U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x34U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x35U],8,vlSymsp->TOP__tb_top__DUT.__PVT__axi_mem_slave_inst__DOT__mem
              [0x36U]);
    vlSelf->__PVT__unnamedblk4__DOT__a = 0x37U;
    __Vtemp_6[0U] = 0x2e766364U;
    __Vtemp_6[1U] = 0x666f726dU;
    __Vtemp_6[2U] = 0x77617665U;
    vlSymsp->_vm_contextp__->dumpfile(VL_CVT_PACK_STR_NW(3, __Vtemp_6));
    vlSymsp->_traceDumpOpen();
    vlSelf->__PVT__i_gpio = (0x200U | vlSelf->__PVT__i_gpio);
    __Vtemp_7[0U] = 0x2e686578U;
    __Vtemp_7[1U] = 0x5f6c6f67U;
    __Vtemp_7[2U] = 0x636f7265U;
    vlSelf->__PVT__core_logger_inst__DOT__fh = VL_FOPEN_NN(
                                                           VL_CVT_PACK_STR_NW(3, __Vtemp_7)
                                                           , 
                                                           std::string{"w"});
    ;
    if (VL_UNLIKELY((0U == vlSelf->__PVT__core_logger_inst__DOT__fh))) {
        VL_WRITEF("[%0t] %%Fatal: core_logger.sv:15: Assertion failed in %Ntb_top.core_logger_inst: Cannot open core_log.hex for writing\n",
                  64,VL_TIME_UNITED_Q(1000),-9,vlSymsp->name());
        VL_STOP_MT("tb/core_logger.sv", 15, "");
    }
}
