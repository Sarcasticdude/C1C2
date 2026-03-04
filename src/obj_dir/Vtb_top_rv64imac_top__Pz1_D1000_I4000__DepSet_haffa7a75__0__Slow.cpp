// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_rv64imac_top__Pz1_D1000_I4000.h"

extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_h5de3c4f1_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_ha96ed2bf_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_h7ca8bf9e_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_he4685dc5_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_h48876156_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_hbd434190_0;
extern const VlUnpacked<CData/*1:0*/, 128> Vtb_top__ConstPool__TABLE_hac1853a8_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_h44d5be0b_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_h422a9fe7_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_hf1f34e79_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_hb94f31fe_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_hcf214628_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_hc5df7c18_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_hadb6bae0_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_h1df290dd_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_he1b09814_0;
extern const VlUnpacked<CData/*0:0*/, 128> Vtb_top__ConstPool__TABLE_h3d0654d9_0;
extern const VlUnpacked<CData/*0:0*/, 16> Vtb_top__ConstPool__TABLE_hde6104a3_0;

VL_ATTR_COLD void Vtb_top_rv64imac_top__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__0(Vtb_top_rv64imac_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+          Vtb_top_rv64imac_top__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__0\n"); );
    // Init
    CData/*0:0*/ controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_ha511d5b2__0;
    controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_ha511d5b2__0 = 0;
    CData/*0:0*/ controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_hed57dd74__0;
    controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_hed57dd74__0 = 0;
    CData/*0:0*/ controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_h1e3d9470__0;
    controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_h1e3d9470__0 = 0;
    CData/*6:0*/ __Vtableidx2;
    __Vtableidx2 = 0;
    CData/*3:0*/ __Vtableidx3;
    __Vtableidx3 = 0;
    // Body
    vlSelf->controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl 
        = ((0x10000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[1U])
            ? ((0x8000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[1U])
                ? ((0x3f8U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                              << 1U)) | (7U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                               >> 9U)))
                : ((0x800U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U])
                    ? ((0x400U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U])
                        ? 3U : 2U) : 0x100U)) : ((0x8000U 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[1U])
                                                  ? 
                                                 ((1U 
                                                   == 
                                                   (7U 
                                                    & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                       >> 9U)))
                                                   ? 
                                                  ((0x3f0U 
                                                    & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                       << 1U)) 
                                                   | (7U 
                                                      & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                         >> 9U)))
                                                   : 
                                                  ((IData)(
                                                           (0xa80U 
                                                            == 
                                                            (0xffcU 
                                                             & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U])))
                                                    ? 
                                                   ((0x100U 
                                                     & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                        << 1U)) 
                                                    | (7U 
                                                       & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                          >> 9U)))
                                                    : 
                                                   ((IData)(
                                                            (0xe0ad0U 
                                                             == 
                                                             (0x3e0ffcU 
                                                              & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U])))
                                                     ? 0x1a6U
                                                     : 
                                                    ((5U 
                                                      == 
                                                      (7U 
                                                       & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                          >> 9U)))
                                                      ? 
                                                     ((0x3f0U 
                                                       & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                          << 1U)) 
                                                      | (7U 
                                                         & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                            >> 9U)))
                                                      : 
                                                     (7U 
                                                      & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                         >> 9U))))))
                                                  : 0U));
    vlSelf->__PVT__icache_use_vipt = ((0U != (0xfU 
                                              & (IData)(
                                                        (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_file_inst__DOT__satp_reg 
                                                         >> 0x3cU)))) 
                                      & (3U > (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__csr_file_inst__priv_lvl)));
    controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_ha511d5b2__0 
        = ((0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                     >> 0xcU)) == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                            >> 0x17U)));
    controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_hed57dd74__0 
        = ((0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                     >> 0xcU)) == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                            >> 0x12U)));
    __Vtableidx2 = (0x7fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                             >> 3U));
    vlSelf->__PVT__reg_write_id = Vtb_top__ConstPool__TABLE_h5de3c4f1_0
        [__Vtableidx2];
    vlSelf->__PVT__mem_write_id = Vtb_top__ConstPool__TABLE_ha96ed2bf_0
        [__Vtableidx2];
    vlSelf->__PVT__mem_to_reg_id = Vtb_top__ConstPool__TABLE_h7ca8bf9e_0
        [__Vtableidx2];
    vlSelf->__PVT__branch_id = Vtb_top__ConstPool__TABLE_he4685dc5_0
        [__Vtableidx2];
    vlSelf->__PVT__alu_src_id = Vtb_top__ConstPool__TABLE_h48876156_0
        [__Vtableidx2];
    vlSelf->__PVT__jump_id = Vtb_top__ConstPool__TABLE_hbd434190_0
        [__Vtableidx2];
    vlSelf->__PVT__alu_op_id = Vtb_top__ConstPool__TABLE_hac1853a8_0
        [__Vtableidx2];
    vlSelf->__PVT__lui_id = Vtb_top__ConstPool__TABLE_h44d5be0b_0
        [__Vtableidx2];
    vlSelf->__PVT__auipc_id = Vtb_top__ConstPool__TABLE_h422a9fe7_0
        [__Vtableidx2];
    vlSelf->__PVT__jal_id = Vtb_top__ConstPool__TABLE_hf1f34e79_0
        [__Vtableidx2];
    vlSelf->__PVT__r_type_id = Vtb_top__ConstPool__TABLE_hb94f31fe_0
        [__Vtableidx2];
    vlSelf->__PVT__sys_inst_id = Vtb_top__ConstPool__TABLE_hcf214628_0
        [__Vtableidx2];
    vlSelf->__PVT__is_atomic_id = Vtb_top__ConstPool__TABLE_hc5df7c18_0
        [__Vtableidx2];
    vlSelf->__PVT__is_word_id = Vtb_top__ConstPool__TABLE_hadb6bae0_0
        [__Vtableidx2];
    vlSelf->__PVT__illegal_inst_id = Vtb_top__ConstPool__TABLE_h1df290dd_0
        [__Vtableidx2];
    vlSelf->__PVT__is_montgomery_id = Vtb_top__ConstPool__TABLE_he1b09814_0
        [__Vtableidx2];
    vlSelf->__PVT__controller_inst__DOT__misc_mem_id 
        = Vtb_top__ConstPool__TABLE_h3d0654d9_0[__Vtableidx2];
    vlSelf->__PVT__core_halted = ((1U == (IData)(vlSelf->__PVT__u_core_dbg_fsm__DOT__pstate)) 
                                  | (2U == (IData)(vlSelf->__PVT__u_core_dbg_fsm__DOT__pstate)));
    __Vtableidx3 = ((8U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                           >> 0x15U)) | (7U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                               >> 0x16U)));
    vlSelf->__PVT__controller_inst__DOT__branch_controller_inst__DOT__comp_result 
        = Vtb_top__ConstPool__TABLE_hde6104a3_0[__Vtableidx3];
    vlSelf->__PVT__dbg_ret = ((~ (IData)(vlSelf->__PVT__u_core_dbg_fsm__DOT__core_running_o_ff)) 
                              & (0U == (IData)(vlSelf->__PVT__u_core_dbg_fsm__DOT__pstate)));
    vlSelf->__PVT__controller_inst__DOT__div_conflict 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__div_busy) 
           & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
              >> 8U));
    vlSelf->__Vcellinp__data_path_inst__external_irq 
        = (1U & ((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__external_irq) 
                 | (VL_REDXOR_32(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__commit_inst) 
                    ^ (VL_REDXOR_32(((((0U < (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__num_entries)) 
                                       & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                          [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head][0xbU] 
                                          >> 0x1dU)) 
                                      & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                          [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head][0xbU] 
                                          >> 0x1cU) 
                                         | (((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                              [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head][5U] 
                                              >> 0xbU) 
                                             & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_rob_id_mem) 
                                                == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head))) 
                                            & (0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)))))
                                      ? (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                                  [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head][0U] 
                                                  >> 5U))
                                      : 0U)) ^ (VL_REDXOR_32(
                                                             ((((0U 
                                                                 < (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__num_entries)) 
                                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                                                   [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head][0xbU] 
                                                                   >> 0x1dU)) 
                                                               & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                                                   [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head][0xbU] 
                                                                   >> 0x1cU) 
                                                                  | (((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                                                       [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head][5U] 
                                                                       >> 0xbU) 
                                                                      & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_rob_id_mem) 
                                                                         == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head))) 
                                                                     & (0U 
                                                                        != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)))))
                                                               ? 
                                                              (0x1fU 
                                                               & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__rob_entries
                                                               [vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rob_inst__DOT__head][0U])
                                                               : 0U)) 
                                                ^ (
                                                   VL_REDXOR_64(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__commit_rdata1) 
                                                   ^ 
                                                   (VL_REDXOR_64(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__commit_rdata2) 
                                                    ^ 
                                                    (VL_REDXOR_8(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__commit_rd) 
                                                     ^ 
                                                     (VL_REDXOR_64(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__commit_data) 
                                                      ^ 
                                                      (VL_REDXOR_64(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__commit_pc) 
                                                       ^ 
                                                       (VL_REDXOR_64(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rvfi_pc_wdata) 
                                                        ^ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__rvfi_valid))))))))))));
    vlSelf->__PVT__controller_inst__DOT__mul_hazard 
        = (((0U != (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                             >> 0xcU))) & ((IData)(controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_ha511d5b2__0) 
                                           | (IData)(controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_hed57dd74__0))) 
           | (((0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage2)) 
               & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage2) 
                   == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                >> 0x17U))) | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage2) 
                                               == (0x1fU 
                                                   & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x12U))))) 
              | (((0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage3)) 
                  & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage3) 
                      == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                   >> 0x17U))) | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage3) 
                                                  == 
                                                  (0x1fU 
                                                   & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x12U))))) 
                 | (((0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage4)) 
                     & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage4) 
                         == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                      >> 0x17U))) | 
                        ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd_stage4) 
                         == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                      >> 0x12U))))) 
                    | (((0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd)) 
                        & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd) 
                            == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                         >> 0x17U))) 
                           | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mul_rd) 
                              == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                           >> 0x12U))))) 
                       | ((0U != (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
                                           >> 0xbU))) 
                          & (((0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
                                        >> 0xbU)) == 
                              (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                        >> 0x17U))) 
                             | ((0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
                                          >> 0xbU)) 
                                == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                             >> 0x12U))))))))));
    vlSelf->__PVT__controller_inst__DOT__exe_use_rs2_id 
        = ((IData)(vlSelf->__PVT__r_type_id) | ((IData)(vlSelf->__PVT__branch_id) 
                                                | ((IData)(vlSelf->__PVT__is_atomic_id) 
                                                   | ((IData)(vlSelf->__PVT__is_montgomery_id) 
                                                      | (IData)(vlSelf->__PVT__mem_write_id)))));
    vlSelf->__PVT__controller_inst__DOT__exe_use_rs1_id 
        = (1U & (~ ((IData)(vlSelf->__PVT__auipc_id) 
                    | (IData)(vlSelf->__PVT__lui_id))));
    vlSelf->__PVT__controller_inst__DOT__branch_hazard 
        = (1U & (((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                   >> 0x1bU) & (IData)(vlSelf->__PVT__controller_inst__DOT__branch_controller_inst__DOT__comp_result)) 
                 | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                    >> 0x1aU)));
    vlSelf->__PVT__dont_trap = (1U & ((0U != (IData)(vlSelf->__PVT__u_core_dbg_fsm__DOT__pstate)) 
                                      | ((IData)(vlSelf->__PVT__dbg_ret) 
                                         | ((((IData)(
                                                      (vlSelf->__PVT__u_core_dbg_fsm__DOT__dcsr 
                                                       >> 2U)) 
                                              | (vlSymsp->TOP__tb_top__DUT.__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                                                 >> 0x1fU)) 
                                             & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
                                                >> 0x11U)) 
                                            | (((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                 >> 0xfU) 
                                                & (IData)(
                                                          (vlSelf->__PVT__u_core_dbg_fsm__DOT__dcsr 
                                                           >> 0xfU))) 
                                               | (IData)(
                                                         (4ULL 
                                                          == 
                                                          (0x204ULL 
                                                           & vlSelf->__PVT__u_core_dbg_fsm__DOT__dcsr))))))));
    controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_h1e3d9470__0 
        = ((IData)(vlSelf->__PVT__controller_inst__DOT__exe_use_rs1_id) 
           & (IData)(controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_hed57dd74__0));
    vlSelf->__PVT__controller_inst__DOT__div_hazard 
        = (((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
             >> 8U) & ((0U != (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                        >> 0xcU))) 
                       & ((IData)(controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_h1e3d9470__0) 
                          | (IData)(controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_ha511d5b2__0)))) 
           | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__div_busy) 
               | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__div_unit__DOT__div_done)) 
              & ((0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__div_unit__DOT__rd_q)) 
                 & (((IData)(vlSelf->__PVT__controller_inst__DOT__exe_use_rs1_id) 
                     & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__div_unit__DOT__rd_q) 
                        == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                     >> 0x12U)))) | 
                    ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__div_unit__DOT__rd_q) 
                     == (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                  >> 0x17U)))))));
    vlSelf->__PVT__controller_inst__DOT__load_hazard_id 
        = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
            >> 0x17U) & ((0U != (0x1fU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                          >> 0xcU))) 
                         & ((IData)(controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_h1e3d9470__0) 
                            | ((IData)(controller_inst__DOT__hazard_handler_inst__DOT____VdfgTmp_ha511d5b2__0) 
                               & (IData)(vlSelf->__PVT__controller_inst__DOT__exe_use_rs2_id)))));
    vlSelf->__PVT__controller_inst__DOT__pipeline_controller_inst__DOT__load_hazard_ 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__load_hazard) 
           | (IData)(vlSelf->__PVT__controller_inst__DOT__load_hazard_id));
}

VL_ATTR_COLD void Vtb_top_rv64imac_top__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__1(Vtb_top_rv64imac_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+          Vtb_top_rv64imac_top__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__1\n"); );
    // Init
    CData/*0:0*/ controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h5e864b10__0;
    controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h5e864b10__0 = 0;
    // Body
    vlSelf->__PVT__mem_wb_reg_clr = ((IData)(vlSelf->__PVT__core_halted) 
                                     | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap));
    vlSelf->__PVT__u_core_dbg_fsm__DOT__nstate = ((0U 
                                                   == (IData)(vlSelf->__PVT__u_core_dbg_fsm__DOT__pstate))
                                                   ? 
                                                  ((1U 
                                                    & (((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                         >> 0xfU) 
                                                        & (IData)(
                                                                  (vlSelf->__PVT__u_core_dbg_fsm__DOT__dcsr 
                                                                   >> 0xfU))) 
                                                       | (((IData)(
                                                                   (vlSelf->__PVT__u_core_dbg_fsm__DOT__dcsr 
                                                                    >> 2U)) 
                                                           | (vlSymsp->TOP__tb_top__DUT.__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                                                              >> 0x1fU)) 
                                                          & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap) 
                                                              | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap_ret_mem)) 
                                                             | (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
                                                                >> 0x11U)))))
                                                    ? 1U
                                                    : 0U)
                                                   : 
                                                  ((1U 
                                                    == (IData)(vlSelf->__PVT__u_core_dbg_fsm__DOT__pstate))
                                                    ? 
                                                   ((0x40000000U 
                                                     & vlSymsp->TOP__tb_top__DUT.__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol)
                                                     ? 2U
                                                     : 1U)
                                                    : 
                                                   ((2U 
                                                     == (IData)(vlSelf->__PVT__u_core_dbg_fsm__DOT__pstate))
                                                     ? 
                                                    ((0x40000000U 
                                                      & vlSymsp->TOP__tb_top__DUT.__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol)
                                                      ? 2U
                                                      : 0U)
                                                     : 0U)));
    vlSelf->controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h6a865139__0 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap) 
           | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap_ret_mem));
    vlSelf->__PVT__controller_inst__DOT__pipeline_controller_inst__DOT__redirect_override 
        = ((IData)(vlSelf->__PVT__controller_inst__DOT__branch_hazard) 
           | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap) 
              | ((IData)(vlSelf->__PVT__dbg_ret) | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__trap_ret_mem))));
    controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h5e864b10__0 
        = ((IData)(vlSelf->__PVT__core_halted) | ((IData)(vlSelf->__PVT__controller_inst__DOT__branch_hazard) 
                                                  | (IData)(vlSelf->controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h6a865139__0)));
    vlSelf->__PVT__redirect_active = ((IData)(vlSelf->__PVT__redirect_pending_q) 
                                      | (IData)(vlSelf->__PVT__controller_inst__DOT__pipeline_controller_inst__DOT__redirect_override));
    vlSelf->__PVT__if_id_reg_clr = ((IData)(vlSelf->__PVT__dbg_ret) 
                                    | (IData)(controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h5e864b10__0));
    vlSelf->__PVT__exe_mem_reg_clr = ((IData)(vlSelf->__PVT__controller_inst__DOT__div_conflict) 
                                      | (IData)(controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h5e864b10__0));
    vlSelf->__PVT__inst_if = (((~ (IData)(vlSelf->__PVT__redirect_active)) 
                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core.__PVT__inport_ack_r))
                               ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core.__PVT__data_r
                               : vlSelf->__PVT__inst_if_hold);
}
