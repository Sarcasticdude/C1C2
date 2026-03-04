// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_data_path__Pz1_D1000_I4000.h"

extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_hb5c9b9e8_0;
extern const VlUnpacked<CData/*7:0*/, 32> Vtb_top__ConstPool__TABLE_habb939b6_0;

VL_ATTR_COLD void Vtb_top_data_path__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__0(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__0\n"); );
    // Init
    QData/*32:0*/ mul_inst__DOT____VdfgExtracted_hea0b23a4__0;
    mul_inst__DOT____VdfgExtracted_hea0b23a4__0 = 0;
    IData/*31:0*/ __Vilp;
    CData/*0:0*/ div_unit__DOT____VdfgTmp_hc2ba8d26__0;
    div_unit__DOT____VdfgTmp_hc2ba8d26__0 = 0;
    CData/*0:0*/ hptw__DOT____VdfgTmp_h5d786508__0;
    hptw__DOT____VdfgTmp_h5d786508__0 = 0;
    CData/*0:0*/ lsu_inst__DOT____VdfgTmp_h94eab745__0;
    lsu_inst__DOT____VdfgTmp_h94eab745__0 = 0;
    VlWide<12>/*381:0*/ rob_inst__DOT____VdfgTmp_hafbd6103__0;
    VL_ZERO_W(382, rob_inst__DOT____VdfgTmp_hafbd6103__0);
    CData/*5:0*/ __Vtableidx2;
    __Vtableidx2 = 0;
    CData/*4:0*/ __Vtableidx3;
    __Vtableidx3 = 0;
    CData/*4:0*/ __Vtableidx4;
    __Vtableidx4 = 0;
    VlWide<3>/*95:0*/ __Vtemp_2;
    VlWide<3>/*95:0*/ __Vtemp_3;
    VlWide<3>/*95:0*/ __Vtemp_4;
    VlWide<3>/*95:0*/ __Vtemp_5;
    VlWide<3>/*95:0*/ __Vtemp_7;
    VlWide<3>/*95:0*/ __Vtemp_8;
    VlWide<5>/*159:0*/ __Vtemp_12;
    VlWide<5>/*159:0*/ __Vtemp_13;
    VlWide<3>/*95:0*/ __Vtemp_16;
    VlWide<5>/*159:0*/ __Vtemp_19;
    VlWide<5>/*159:0*/ __Vtemp_20;
    VlWide<3>/*95:0*/ __Vtemp_23;
    VlWide<3>/*95:0*/ __Vtemp_24;
    VlWide<3>/*95:0*/ __Vtemp_25;
    VlWide<3>/*95:0*/ __Vtemp_26;
    VlWide<3>/*95:0*/ __Vtemp_27;
    VlWide<3>/*95:0*/ __Vtemp_28;
    VlWide<3>/*95:0*/ __Vtemp_29;
    VlWide<3>/*95:0*/ __Vtemp_30;
    VlWide<3>/*95:0*/ __Vtemp_78;
    VlWide<3>/*95:0*/ __Vtemp_79;
    VlWide<3>/*95:0*/ __Vtemp_84;
    VlWide<3>/*95:0*/ __Vtemp_85;
    VlWide<3>/*95:0*/ __Vtemp_90;
    VlWide<3>/*95:0*/ __Vtemp_91;
    VlWide<3>/*95:0*/ __Vtemp_95;
    VlWide<3>/*95:0*/ __Vtemp_96;
    // Body
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_empty 
        = (0U == (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count));
    vlSelf->__PVT__rob_inst__DOT__rob_full = (0x40U 
                                              == (IData)(vlSelf->__PVT__rob_inst__DOT__num_entries));
    vlSelf->__PVT__mul_inst__DOT__mul_inst_z1__DOT__a_hi_ext 
        = ((0x20000U & ((IData)((vlSelf->__PVT__mul_inst__DOT__alo_ahi_ext_ff 
                                 >> 0x21U)) << 0x11U)) 
           | (0x1ffffU & (IData)((vlSelf->__PVT__mul_inst__DOT__alo_ahi_ext_ff 
                                  >> 0x11U))));
    vlSelf->__PVT__mul_inst__DOT__mul_inst_z1__DOT__b_hi_ext 
        = ((0x20000U & ((IData)((vlSelf->__PVT__mul_inst__DOT__bhi_blo_ext_ff 
                                 >> 0x21U)) << 0x11U)) 
           | (0x1ffffU & (IData)((vlSelf->__PVT__mul_inst__DOT__bhi_blo_ext_ff 
                                  >> 0x11U))));
    vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__transaction_in_progress 
        = ((IData)(vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__load_in_progress) 
           | (IData)(vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__store_in_progress));
    __Vtemp_2[0U] = vlSelf->__PVT__mul_inst__DOT__z2_p_z0_ff2[0U];
    __Vtemp_2[1U] = vlSelf->__PVT__mul_inst__DOT__z2_p_z0_ff2[1U];
    __Vtemp_2[2U] = vlSelf->__PVT__mul_inst__DOT__z2_p_z0_ff2[2U];
    __Vtemp_3[0U] = vlSelf->__PVT__mul_inst__DOT__z1_ff2[0U];
    __Vtemp_3[1U] = vlSelf->__PVT__mul_inst__DOT__z1_ff2[1U];
    __Vtemp_3[2U] = vlSelf->__PVT__mul_inst__DOT__z1_ff2[2U];
    VL_ADD_W(3, __Vtemp_4, __Vtemp_2, __Vtemp_3);
    vlSelf->__PVT__mul_inst__DOT__middle_ff2[0U] = 
        __Vtemp_4[0U];
    vlSelf->__PVT__mul_inst__DOT__middle_ff2[1U] = 
        __Vtemp_4[1U];
    vlSelf->__PVT__mul_inst__DOT__middle_ff2[2U] = 
        (0x1fU & __Vtemp_4[2U]);
    vlSelf->__PVT__corrected_pc_if2 = ((0U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))
                                        ? vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg
                                        : ((1U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))
                                            ? ((1U 
                                                & (IData)(
                                                          (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                           >> 1U)))
                                                ? (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                   - 4ULL)
                                                : (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                   - 2ULL))
                                            : ((2U 
                                                == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))
                                                ? (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                   - 2ULL)
                                                : 0ULL)));
    if (vlSelf->__PVT__iadu_inst__DOT__flushed_sticky) {
        vlSelf->__PVT__corrected_pc_if2 = vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg;
    }
    __Vtemp_5[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__b1);
    __Vtemp_5[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__u_divu__DOT__b1 
                             >> 0x20U));
    __Vtemp_5[2U] = 0U;
    if (VL_GTE_W(3, vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc, __Vtemp_5)) {
        __Vtemp_7[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__b1);
        __Vtemp_7[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__u_divu__DOT__b1 
                                 >> 0x20U));
        __Vtemp_7[2U] = 0U;
        VL_SUB_W(3, __Vtemp_8, vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc, __Vtemp_7);
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[0U] 
            = __Vtemp_8[0U];
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[1U] 
            = __Vtemp_8[1U];
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[2U] 
            = (1U & __Vtemp_8[2U]);
        vlSelf->div_unit__DOT__u_divu__DOT____Vconcswap_1_h4b897af7__0[0U] 
            = (((IData)((((QData)((IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[1U])) 
                          << 0x20U) | (QData)((IData)(
                                                      vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[0U])))) 
                << 1U) | (1U & (IData)((vlSelf->__PVT__div_unit__DOT__u_divu__DOT__quo 
                                        >> 0x3fU))));
        vlSelf->div_unit__DOT__u_divu__DOT____Vconcswap_1_h4b897af7__0[1U] 
            = (((IData)((((QData)((IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[1U])) 
                          << 0x20U) | (QData)((IData)(
                                                      vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[0U])))) 
                >> 0x1fU) | ((IData)(((((QData)((IData)(
                                                        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[1U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[0U]))) 
                                      >> 0x20U)) << 1U));
        vlSelf->div_unit__DOT__u_divu__DOT____Vconcswap_1_h4b897af7__0[2U] 
            = ((IData)(((((QData)((IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[1U])) 
                          << 0x20U) | (QData)((IData)(
                                                      vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[0U]))) 
                        >> 0x20U)) >> 0x1fU);
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[0U] 
            = vlSelf->div_unit__DOT__u_divu__DOT____Vconcswap_1_h4b897af7__0[0U];
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[1U] 
            = vlSelf->div_unit__DOT__u_divu__DOT____Vconcswap_1_h4b897af7__0[1U];
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[2U] 
            = vlSelf->div_unit__DOT__u_divu__DOT____Vconcswap_1_h4b897af7__0[2U];
    } else {
        __Vtemp_12[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__quo);
        __Vtemp_12[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__u_divu__DOT__quo 
                                  >> 0x20U));
        __Vtemp_12[2U] = (IData)((((QData)((IData)(
                                                   vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc[1U])) 
                                   << 0x20U) | (QData)((IData)(
                                                               vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc[0U]))));
        __Vtemp_12[3U] = (IData)(((((QData)((IData)(
                                                    vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc[1U])) 
                                    << 0x20U) | (QData)((IData)(
                                                                vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc[0U]))) 
                                  >> 0x20U));
        __Vtemp_12[4U] = 0U;
        VL_SHIFTL_WWI(129,129,32, __Vtemp_13, __Vtemp_12, 1U);
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[0U] 
            = __Vtemp_13[2U];
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[1U] 
            = __Vtemp_13[3U];
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc_next[2U] 
            = (1U & __Vtemp_13[4U]);
    }
    __Vtemp_16[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__b1);
    __Vtemp_16[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__u_divu__DOT__b1 
                              >> 0x20U));
    __Vtemp_16[2U] = 0U;
    if (VL_GTE_W(3, vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc, __Vtemp_16)) {
        vlSelf->div_unit__DOT__u_divu__DOT____Vconcswap_1_h4b6fbeae__0 
            = (1ULL | (vlSelf->__PVT__div_unit__DOT__u_divu__DOT__quo 
                       << 1U));
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__quo_next 
            = vlSelf->div_unit__DOT__u_divu__DOT____Vconcswap_1_h4b6fbeae__0;
    } else {
        __Vtemp_19[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__quo);
        __Vtemp_19[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__u_divu__DOT__quo 
                                  >> 0x20U));
        __Vtemp_19[2U] = (IData)((((QData)((IData)(
                                                   vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc[1U])) 
                                   << 0x20U) | (QData)((IData)(
                                                               vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc[0U]))));
        __Vtemp_19[3U] = (IData)(((((QData)((IData)(
                                                    vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc[1U])) 
                                    << 0x20U) | (QData)((IData)(
                                                                vlSelf->__PVT__div_unit__DOT__u_divu__DOT__acc[0U]))) 
                                  >> 0x20U));
        __Vtemp_19[4U] = 0U;
        VL_SHIFTL_WWI(129,129,32, __Vtemp_20, __Vtemp_19, 1U);
        vlSelf->__PVT__div_unit__DOT__u_divu__DOT__quo_next 
            = (((QData)((IData)(__Vtemp_20[1U])) << 0x20U) 
               | (QData)((IData)(__Vtemp_20[0U])));
    }
    __Vtableidx2 = (((IData)(vlSelf->__PVT__PageType) 
                     << 4U) | (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6));
    vlSelf->__PVT__hptw__DOT__NextPageType = Vtb_top__ConstPool__TABLE_hb5c9b9e8_0
        [__Vtableidx2];
    vlSelf->__PVT__jalr_exe = (IData)((0x100000U == 
                                       (0x120000U & 
                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])));
    mul_inst__DOT____VdfgExtracted_hea0b23a4__0 = (
                                                   ((QData)((IData)(
                                                                    (1U 
                                                                     & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                                                        >> 0xbU)))) 
                                                    << 0x20U) 
                                                   | (QData)((IData)(
                                                                     ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                                                       << 0x14U) 
                                                                      | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
                                                                         >> 0xcU)))));
    if ((0x800U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) {
        vlSelf->__PVT__mul_inst__DOT__b_hi_ext = (QData)((IData)(
                                                                 ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                                                   << 0x14U) 
                                                                  | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                                     >> 0xcU))));
        vlSelf->__PVT__mul_inst__DOT__a_hi_ext = (QData)((IData)(
                                                                 ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                                                   << 0x14U) 
                                                                  | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
                                                                     >> 0xcU))));
    } else if ((0x400U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) {
        if ((0x200U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) {
            vlSelf->__PVT__mul_inst__DOT__b_hi_ext 
                = (QData)((IData)(((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                    << 0x14U) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                 >> 0xcU))));
            vlSelf->__PVT__mul_inst__DOT__a_hi_ext 
                = (QData)((IData)(((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                    << 0x14U) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
                                                 >> 0xcU))));
        } else {
            vlSelf->__PVT__mul_inst__DOT__b_hi_ext 
                = (QData)((IData)(((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                    << 0x14U) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                 >> 0xcU))));
            vlSelf->__PVT__mul_inst__DOT__a_hi_ext 
                = mul_inst__DOT____VdfgExtracted_hea0b23a4__0;
        }
    } else {
        vlSelf->__PVT__mul_inst__DOT__b_hi_ext = (((QData)((IData)(
                                                                   (1U 
                                                                    & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                                                       >> 0xbU)))) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                                                      << 0x14U) 
                                                                     | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                                        >> 0xcU)))));
        vlSelf->__PVT__mul_inst__DOT__a_hi_ext = mul_inst__DOT____VdfgExtracted_hea0b23a4__0;
    }
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2767f0cc__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_head_ptr][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2767f0cc__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_head_ptr][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2767f0cc__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_head_ptr][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2767f0cc__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_head_ptr][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2767f0cc__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_head_ptr][4U];
    vlSelf->__PVT__div_unit__DOT__is_rem = ((6U == (IData)(vlSelf->__PVT__div_unit__DOT__funct3_q)) 
                                            | (7U == (IData)(vlSelf->__PVT__div_unit__DOT__funct3_q)));
    vlSelf->__PVT__mul_rob_id = 0U;
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines 
        = ((((~ (IData)((0U != (0x7fffffffU & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
             & (~ (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                   >> 0x1fU))) << 0x1fU) | ((0x40000000U 
                                             & (((~ (IData)(
                                                            (0U 
                                                             != 
                                                             (0x3fffffffU 
                                                              & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                 & (~ 
                                                    (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                     >> 0x1eU))) 
                                                << 0x1eU)) 
                                            | ((0x20000000U 
                                                & (((~ (IData)(
                                                               (0U 
                                                                != 
                                                                (0x1fffffffU 
                                                                 & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                    & (~ 
                                                       (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                        >> 0x1dU))) 
                                                   << 0x1dU)) 
                                               | ((0x10000000U 
                                                   & (((~ (IData)(
                                                                  (0U 
                                                                   != 
                                                                   (0xfffffffU 
                                                                    & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                       & (~ 
                                                          (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                           >> 0x1cU))) 
                                                      << 0x1cU)) 
                                                  | ((0x8000000U 
                                                      & (((~ (IData)(
                                                                     (0U 
                                                                      != 
                                                                      (0x7ffffffU 
                                                                       & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                          & (~ 
                                                             (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                              >> 0x1bU))) 
                                                         << 0x1bU)) 
                                                     | ((0x4000000U 
                                                         & (((~ (IData)(
                                                                        (0U 
                                                                         != 
                                                                         (0x3ffffffU 
                                                                          & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                             & (~ 
                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                 >> 0x1aU))) 
                                                            << 0x1aU)) 
                                                        | ((0x2000000U 
                                                            & (((~ (IData)(
                                                                           (0U 
                                                                            != 
                                                                            (0x1ffffffU 
                                                                             & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                & (~ 
                                                                   (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                    >> 0x19U))) 
                                                               << 0x19U)) 
                                                           | ((0x1000000U 
                                                               & (((~ (IData)(
                                                                              (0U 
                                                                               != 
                                                                               (0xffffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                   & (~ 
                                                                      (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                       >> 0x18U))) 
                                                                  << 0x18U)) 
                                                              | ((0x800000U 
                                                                  & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7fffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                      & (~ 
                                                                         (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                          >> 0x17U))) 
                                                                     << 0x17U)) 
                                                                 | ((0x400000U 
                                                                     & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3fffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                         & (~ 
                                                                            (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                             >> 0x16U))) 
                                                                        << 0x16U)) 
                                                                    | ((0x200000U 
                                                                        & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1fffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                            & (~ 
                                                                               (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x15U))) 
                                                                           << 0x15U)) 
                                                                       | ((0x100000U 
                                                                           & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xfffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                               & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x14U))) 
                                                                              << 0x14U)) 
                                                                          | ((0x80000U 
                                                                              & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7ffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x13U))) 
                                                                                << 0x13U)) 
                                                                             | ((0x40000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3ffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x12U))) 
                                                                                << 0x12U)) 
                                                                                | ((0x20000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1ffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x11U))) 
                                                                                << 0x11U)) 
                                                                                | ((0x10000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xffffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x10U))) 
                                                                                << 0x10U)) 
                                                                                | ((0x8000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7fffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xfU))) 
                                                                                << 0xfU)) 
                                                                                | ((0x4000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3fffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xeU))) 
                                                                                << 0xeU)) 
                                                                                | ((0x2000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1fffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xdU))) 
                                                                                << 0xdU)) 
                                                                                | ((0x1000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xfffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xcU))) 
                                                                                << 0xcU)) 
                                                                                | ((0x800U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7ffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xbU))) 
                                                                                << 0xbU)) 
                                                                                | ((0x400U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3ffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xaU))) 
                                                                                << 0xaU)) 
                                                                                | ((0x200U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1ffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 9U))) 
                                                                                << 9U)) 
                                                                                | ((0x100U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xffU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 8U))) 
                                                                                << 8U)) 
                                                                                | ((0x80U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7fU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 7U))) 
                                                                                << 7U)) 
                                                                                | ((0x40U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3fU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 6U))) 
                                                                                << 6U)) 
                                                                                | ((0x20U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1fU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 5U))) 
                                                                                << 5U)) 
                                                                                | ((0x10U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xfU 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 4U))) 
                                                                                << 4U)) 
                                                                                | ((8U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (7U 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 3U))) 
                                                                                << 3U)) 
                                                                                | ((4U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (3U 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 2U))) 
                                                                                << 2U)) 
                                                                                | (((IData)(
                                                                                (1U 
                                                                                == 
                                                                                (3U 
                                                                                & vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))) 
                                                                                << 1U) 
                                                                                | (1U 
                                                                                & (~ vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits)))))))))))))))))))))))))))))))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines 
        = ((((~ (IData)((0U != (0x7fffffffU & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
             & (~ (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                   >> 0x1fU))) << 0x1fU) | ((0x40000000U 
                                             & (((~ (IData)(
                                                            (0U 
                                                             != 
                                                             (0x3fffffffU 
                                                              & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                 & (~ 
                                                    (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                     >> 0x1eU))) 
                                                << 0x1eU)) 
                                            | ((0x20000000U 
                                                & (((~ (IData)(
                                                               (0U 
                                                                != 
                                                                (0x1fffffffU 
                                                                 & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                    & (~ 
                                                       (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                        >> 0x1dU))) 
                                                   << 0x1dU)) 
                                               | ((0x10000000U 
                                                   & (((~ (IData)(
                                                                  (0U 
                                                                   != 
                                                                   (0xfffffffU 
                                                                    & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                       & (~ 
                                                          (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                           >> 0x1cU))) 
                                                      << 0x1cU)) 
                                                  | ((0x8000000U 
                                                      & (((~ (IData)(
                                                                     (0U 
                                                                      != 
                                                                      (0x7ffffffU 
                                                                       & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                          & (~ 
                                                             (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                              >> 0x1bU))) 
                                                         << 0x1bU)) 
                                                     | ((0x4000000U 
                                                         & (((~ (IData)(
                                                                        (0U 
                                                                         != 
                                                                         (0x3ffffffU 
                                                                          & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                             & (~ 
                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                 >> 0x1aU))) 
                                                            << 0x1aU)) 
                                                        | ((0x2000000U 
                                                            & (((~ (IData)(
                                                                           (0U 
                                                                            != 
                                                                            (0x1ffffffU 
                                                                             & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                & (~ 
                                                                   (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                    >> 0x19U))) 
                                                               << 0x19U)) 
                                                           | ((0x1000000U 
                                                               & (((~ (IData)(
                                                                              (0U 
                                                                               != 
                                                                               (0xffffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                   & (~ 
                                                                      (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                       >> 0x18U))) 
                                                                  << 0x18U)) 
                                                              | ((0x800000U 
                                                                  & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7fffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                      & (~ 
                                                                         (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                          >> 0x17U))) 
                                                                     << 0x17U)) 
                                                                 | ((0x400000U 
                                                                     & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3fffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                         & (~ 
                                                                            (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                             >> 0x16U))) 
                                                                        << 0x16U)) 
                                                                    | ((0x200000U 
                                                                        & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1fffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                            & (~ 
                                                                               (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x15U))) 
                                                                           << 0x15U)) 
                                                                       | ((0x100000U 
                                                                           & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xfffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                               & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x14U))) 
                                                                              << 0x14U)) 
                                                                          | ((0x80000U 
                                                                              & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7ffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x13U))) 
                                                                                << 0x13U)) 
                                                                             | ((0x40000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3ffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x12U))) 
                                                                                << 0x12U)) 
                                                                                | ((0x20000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1ffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x11U))) 
                                                                                << 0x11U)) 
                                                                                | ((0x10000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xffffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0x10U))) 
                                                                                << 0x10U)) 
                                                                                | ((0x8000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7fffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xfU))) 
                                                                                << 0xfU)) 
                                                                                | ((0x4000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3fffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xeU))) 
                                                                                << 0xeU)) 
                                                                                | ((0x2000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1fffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xdU))) 
                                                                                << 0xdU)) 
                                                                                | ((0x1000U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xfffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xcU))) 
                                                                                << 0xcU)) 
                                                                                | ((0x800U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7ffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xbU))) 
                                                                                << 0xbU)) 
                                                                                | ((0x400U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3ffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 0xaU))) 
                                                                                << 0xaU)) 
                                                                                | ((0x200U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1ffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 9U))) 
                                                                                << 9U)) 
                                                                                | ((0x100U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xffU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 8U))) 
                                                                                << 8U)) 
                                                                                | ((0x80U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x7fU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 7U))) 
                                                                                << 7U)) 
                                                                                | ((0x40U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x3fU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 6U))) 
                                                                                << 6U)) 
                                                                                | ((0x20U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x1fU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 5U))) 
                                                                                << 5U)) 
                                                                                | ((0x10U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0xfU 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 4U))) 
                                                                                << 4U)) 
                                                                                | ((8U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (7U 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 3U))) 
                                                                                << 3U)) 
                                                                                | ((4U 
                                                                                & (((~ (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (3U 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))))) 
                                                                                & (~ 
                                                                                (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits 
                                                                                >> 2U))) 
                                                                                << 2U)) 
                                                                                | (((IData)(
                                                                                (1U 
                                                                                == 
                                                                                (3U 
                                                                                & vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits))) 
                                                                                << 1U) 
                                                                                | (1U 
                                                                                & (~ vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits)))))))))))))))))))))))))))))))));
    rob_inst__DOT____VdfgTmp_hafbd6103__0[0U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][0U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[1U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][1U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[2U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][2U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[3U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][3U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[4U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][4U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[5U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][5U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[6U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][6U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[7U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][7U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[8U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][8U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[9U] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][9U];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[0xaU] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][0xaU];
    rob_inst__DOT____VdfgTmp_hafbd6103__0[0xbU] = vlSelf->__PVT__rob_inst__DOT__rob_entries
        [vlSelf->__PVT__rob_inst__DOT__head][0xbU];
    vlSelf->__PVT__mul_inst__DOT__retiring_ff3 = 0U;
    vlSelf->__PVT__mul_inst__DOT__retiring_ff2 = 0U;
    vlSelf->__PVT__mul_inst__DOT__retiring_ff1 = 0U;
    vlSelf->__PVT__mul_inst__DOT__retiring_ff = 0U;
    if (vlSelf->__PVT__mul_inst__DOT__valid_ff3) {
        vlSelf->__PVT__mul_rob_id = vlSelf->__PVT__mul_inst__DOT__rob_id_ff3;
        vlSelf->__PVT__mul_inst__DOT__retiring_ff3 = 1U;
    } else if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff2) 
                & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff2))) {
        vlSelf->__PVT__mul_rob_id = vlSelf->__PVT__mul_inst__DOT__rob_id_ff2;
        vlSelf->__PVT__mul_inst__DOT__retiring_ff2 = 1U;
    } else if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff1) 
                & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff1))) {
        vlSelf->__PVT__mul_rob_id = vlSelf->__PVT__mul_inst__DOT__rob_id_ff1;
        vlSelf->__PVT__mul_inst__DOT__retiring_ff1 = 1U;
    } else if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff) 
                & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff))) {
        vlSelf->__PVT__mul_rob_id = vlSelf->__PVT__mul_inst__DOT__rob_id_ff;
        vlSelf->__PVT__mul_inst__DOT__retiring_ff = 1U;
    }
    vlSelf->__PVT__mul_ready = ((((IData)(vlSelf->__PVT__mul_inst__DOT__retiring_ff3) 
                                  | (IData)(vlSelf->__PVT__mul_inst__DOT__retiring_ff2)) 
                                 | (IData)(vlSelf->__PVT__mul_inst__DOT__retiring_ff1)) 
                                | (IData)(vlSelf->__PVT__mul_inst__DOT__retiring_ff));
    if (((vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
          >> 0x14U) & (((vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                         >> 0x1bU) == (0x1fU & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU] 
                                                 << 2U) 
                                                | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                   >> 0x1eU)))) 
                       & (0U != (vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                                 >> 0x1bU))))) {
        if (((vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
              >> 0x14U) & (((vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                             >> 0x1bU) == (0x1fU & 
                                           ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU] 
                                             << 2U) 
                                            | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                               >> 0x1eU)))) 
                           & (0U != (vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                                     >> 0x1bU))))) {
            vlSelf->__PVT__mem_wdata_frw_mem_tmp = 
                (((QData)((IData)(vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU])) 
                  << 0x25U) | (((QData)((IData)(vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xeU])) 
                                << 5U) | ((QData)((IData)(
                                                          vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xdU])) 
                                          >> 0x1bU)));
        }
    } else {
        vlSelf->__PVT__mem_wdata_frw_mem_tmp = (((QData)((IData)(
                                                                 vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])) 
                                                 << 0x2fU) 
                                                | (((QData)((IData)(
                                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xbU])) 
                                                    << 0xfU) 
                                                   | ((QData)((IData)(
                                                                      vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                                                      >> 0x11U)));
    }
    vlSelf->__PVT__rvfi_pc_wdata = ((0x400U & vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU])
                                     ? vlSelf->__PVT__PC_inst__DOT__n_bit_reg
                                     : (((QData)((IData)(
                                                         vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                                         << 0x3bU) 
                                        | (((QData)((IData)(
                                                            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[3U])) 
                                            << 0x1bU) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U])) 
                                              >> 5U))));
    __Vtemp_23[0U] = (IData)(vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p0_ff);
    __Vtemp_23[1U] = (((- (IData)((1U & (IData)((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p0_ff 
                                                 >> 0x20U))))) 
                       << 2U) | (IData)((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p0_ff 
                                         >> 0x20U)));
    __Vtemp_23[2U] = ((- (IData)((1U & (IData)((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p0_ff 
                                                >> 0x20U))))) 
                      >> 0x1eU);
    __Vtemp_24[0U] = (IData)((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p1_ff 
                              << 0x10U));
    __Vtemp_24[1U] = (((- (IData)((1U & (IData)((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p1_ff 
                                                 >> 0x20U))))) 
                       << 0x12U) | (IData)(((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p1_ff 
                                             << 0x10U) 
                                            >> 0x20U)));
    __Vtemp_24[2U] = (3U & ((- (IData)((1U & (IData)(
                                                     (vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p1_ff 
                                                      >> 0x20U))))) 
                            >> 0xeU));
    __Vtemp_25[0U] = (IData)((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p2_ff 
                              << 0x10U));
    __Vtemp_25[1U] = (((- (IData)((1U & (IData)((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p2_ff 
                                                 >> 0x20U))))) 
                       << 0x12U) | (IData)(((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p2_ff 
                                             << 0x10U) 
                                            >> 0x20U)));
    __Vtemp_25[2U] = (3U & ((- (IData)((1U & (IData)(
                                                     (vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p2_ff 
                                                      >> 0x20U))))) 
                            >> 0xeU));
    __Vtemp_26[0U] = (IData)(vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p3_ff);
    __Vtemp_26[1U] = (IData)((vlSelf->__PVT__mul_inst__DOT__mul_inst_z0__DOT__p3_ff 
                              >> 0x20U));
    __Vtemp_26[2U] = 0U;
    VL_SHIFTL_WWI(66,66,32, __Vtemp_27, __Vtemp_26, 0x20U);
    VL_ADD_W(3, __Vtemp_28, __Vtemp_25, __Vtemp_27);
    VL_ADD_W(3, __Vtemp_29, __Vtemp_24, __Vtemp_28);
    VL_ADD_W(3, __Vtemp_30, __Vtemp_23, __Vtemp_29);
    vlSelf->__PVT__mul_inst__DOT__z0_ff[0U] = __Vtemp_30[0U];
    vlSelf->__PVT__mul_inst__DOT__z0_ff[1U] = __Vtemp_30[1U];
    vlSelf->__PVT__mul_inst__DOT__z0_ff[2U] = (3U & 
                                               __Vtemp_30[2U]);
    vlSelf->__PVT__iadu_inst__DOT__its_a_jump = ((4ULL 
                                                  + vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg) 
                                                 != vlSelf->__PVT__PC_inst__DOT__n_bit_reg);
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(1U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(1U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(1U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(1U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(1U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(2U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(2U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(2U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(2U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(2U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(3U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(3U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(3U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(3U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(3U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(4U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(4U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(4U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(4U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(4U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(5U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(5U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(5U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(5U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(5U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(6U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(6U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(6U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(6U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(6U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(7U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(7U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(7U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(7U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(7U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(1U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(1U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(1U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(1U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(1U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(2U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(2U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(2U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(2U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(2U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(3U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(3U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(3U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(3U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(3U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(4U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(4U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(4U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(4U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(4U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(5U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(5U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(5U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(5U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(5U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(6U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(6U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(6U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(6U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(6U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(7U)))][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(7U)))][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(7U)))][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(7U)))][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(7U)))][4U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr][0U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr][1U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[2U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr][2U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[3U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr][3U];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[4U] 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
        [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr][4U];
    vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__do_enq 
        = ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
            >> 0x1cU) & ((8U != (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__count)) 
                         & (~ ((IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__last_enq_valid) 
                               & ((IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__last_enq_rob_id) 
                                  == (0x3fU & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                                << 1U) 
                                               | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                  >> 0x1fU))))))));
    vlSelf->__PVT__alu_to_reg_mem = (1U & (~ (IData)(
                                                     (0U 
                                                      != 
                                                      (0x6800000U 
                                                       & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])))));
    vlSelf->__PVT__mul_rd = 0U;
    if (vlSelf->__PVT__mul_inst__DOT__valid_ff3) {
        vlSelf->__PVT__mul_rd = vlSelf->__PVT__mul_inst__DOT__rd_ff3;
        if (vlSelf->__PVT__mul_inst__DOT__is_word_ff3) {
            vlSelf->__PVT__mul_inst__DOT__final_product[0U] 
                = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff3[0U] 
                                >> 0x1fU))) << 0x1fU) 
                   | (0x7fffffffU & vlSelf->__PVT__mul_inst__DOT__z0_ff3[0U]));
            vlSelf->__PVT__mul_inst__DOT__final_product[1U] 
                = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff3[0U] 
                                >> 0x1fU))) >> 1U) 
                   | ((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff3[0U] 
                                  >> 0x1fU))) << 0x1fU));
            vlSelf->__PVT__mul_inst__DOT__final_product[2U] 
                = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff3[0U] 
                                >> 0x1fU))) >> 1U) 
                   | ((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff3[0U] 
                                  >> 0x1fU))) << 0x1fU));
            vlSelf->__PVT__mul_inst__DOT__final_product[3U] 
                = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff3[0U] 
                                >> 0x1fU))) >> 1U) 
                   | ((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff3[0U] 
                                  >> 0x1fU))) << 0x1fU));
        } else {
            vlSelf->__PVT__mul_inst__DOT__final_product[0U] 
                = vlSelf->__PVT__mul_inst__DOT__final_product_ff3[0U];
            vlSelf->__PVT__mul_inst__DOT__final_product[1U] 
                = vlSelf->__PVT__mul_inst__DOT__final_product_ff3[1U];
            vlSelf->__PVT__mul_inst__DOT__final_product[2U] 
                = vlSelf->__PVT__mul_inst__DOT__final_product_ff3[2U];
            vlSelf->__PVT__mul_inst__DOT__final_product[3U] 
                = vlSelf->__PVT__mul_inst__DOT__final_product_ff3[3U];
        }
        vlSelf->__PVT__mul_inst__DOT__final_funct3 
            = vlSelf->__PVT__mul_inst__DOT__funct3_ff3;
    } else if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff2) 
                & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff2))) {
        vlSelf->__PVT__mul_rd = vlSelf->__PVT__mul_rd_stage4;
        vlSelf->__PVT__mul_inst__DOT__final_product[0U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff2[0U] 
                            >> 0x1fU))) << 0x1fU) | 
               (0x7fffffffU & vlSelf->__PVT__mul_inst__DOT__z0_ff2[0U]));
        vlSelf->__PVT__mul_inst__DOT__final_product[1U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff2[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff2[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_product[2U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff2[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff2[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_product[3U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff2[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff2[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_funct3 
            = vlSelf->__PVT__mul_inst__DOT__funct3_ff2;
    } else if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff1) 
                & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff1))) {
        vlSelf->__PVT__mul_rd = vlSelf->__PVT__mul_rd_stage3;
        vlSelf->__PVT__mul_inst__DOT__final_product[0U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff1[0U] 
                            >> 0x1fU))) << 0x1fU) | 
               (0x7fffffffU & vlSelf->__PVT__mul_inst__DOT__z0_ff1[0U]));
        vlSelf->__PVT__mul_inst__DOT__final_product[1U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff1[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff1[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_product[2U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff1[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff1[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_product[3U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff1[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff1[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_funct3 
            = vlSelf->__PVT__mul_inst__DOT__funct3_ff1;
    } else {
        if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff) 
             & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff))) {
            vlSelf->__PVT__mul_rd = vlSelf->__PVT__mul_rd_stage2;
        }
        vlSelf->__PVT__mul_inst__DOT__final_product[0U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff[0U] 
                            >> 0x1fU))) << 0x1fU) | 
               (0x7fffffffU & vlSelf->__PVT__mul_inst__DOT__z0_ff[0U]));
        vlSelf->__PVT__mul_inst__DOT__final_product[1U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_product[2U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_product[3U] 
            = (((- (IData)((vlSelf->__PVT__mul_inst__DOT__z0_ff[0U] 
                            >> 0x1fU))) >> 1U) | ((- (IData)(
                                                             (vlSelf->__PVT__mul_inst__DOT__z0_ff[0U] 
                                                              >> 0x1fU))) 
                                                  << 0x1fU));
        vlSelf->__PVT__mul_inst__DOT__final_funct3 
            = vlSelf->__PVT__mul_inst__DOT__funct3_ff;
    }
    vlSelf->__PVT__div_unit__DOT__is_signed = ((4U 
                                                == (IData)(vlSelf->__PVT__div_unit__DOT__funct3_q)) 
                                               | (6U 
                                                  == (IData)(vlSelf->__PVT__div_unit__DOT__funct3_q)));
    vlSelf->__Vcellinp__dmmu__AtomicAccessM = ((9U 
                                                == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                               & (0U 
                                                  != 
                                                  ((0x80000U 
                                                    & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])
                                                    ? 
                                                   (((2U 
                                                      == 
                                                      (0x1fU 
                                                       & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                                                          >> 0xcU))) 
                                                     | (3U 
                                                        == 
                                                        (0x1fU 
                                                         & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                                                            >> 0xcU))))
                                                     ? 1U
                                                     : 2U)
                                                    : 0U)));
    if ((0x200000U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
        if ((0x200000U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
            vlSelf->__PVT__alu_op2_exe = (((QData)((IData)(
                                                           vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U])) 
                                           << 0x34U) 
                                          | (((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U])) 
                                              << 0x14U) 
                                             | ((QData)((IData)(
                                                                vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U])) 
                                                >> 0xcU)));
        }
    } else {
        vlSelf->__PVT__alu_op2_exe = (((QData)((IData)(
                                                       vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                       << 0x34U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U])) 
                                        << 0x14U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U])) 
                                        >> 0xcU)));
    }
    if ((0x40000U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
        if ((0x40000U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
            vlSelf->__PVT__alu_op1_exe = (((QData)((IData)(
                                                           vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU])) 
                                           << 0x25U) 
                                          | (((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU])) 
                                              << 5U) 
                                             | ((QData)((IData)(
                                                                vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                                >> 0x1bU)));
        }
    } else {
        vlSelf->__PVT__alu_op1_exe = (((QData)((IData)(
                                                       vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U])) 
                                       << 0x34U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U])) 
                                        << 0x14U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                        >> 0xcU)));
    }
    vlSelf->__PVT__lsu_stall = (((8U == (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__count)) 
                                 & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                    >> 0x1cU)) | ((8U 
                                                   == (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                                                  & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                     >> 0x1dU)));
    vlSelf->__PVT__lsu_inst__DOT__st_fwd_data_o = (
                                                   ((QData)((IData)(
                                                                    vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                    [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][2U])) 
                                                    << 0x3fU) 
                                                   | (((QData)((IData)(
                                                                       vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                       [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][1U])) 
                                                       << 0x1fU) 
                                                      | ((QData)((IData)(
                                                                         vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                         [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][0U])) 
                                                         >> 1U)));
    vlSelf->__PVT__dcache_mode_pipt = (1U & ((~ ((0U 
                                                  != 
                                                  (0xfU 
                                                   & (IData)(
                                                             (vlSelf->__PVT__csr_file_inst__DOT__satp_reg 
                                                              >> 0x3cU)))) 
                                                 & (3U 
                                                    > 
                                                    (3U 
                                                     & (((3U 
                                                          == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                                         & (IData)(
                                                                   (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                                    >> 0x11U)))
                                                         ? (IData)(
                                                                   (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                                    >> 0xbU))
                                                         : (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))))) 
                                             | (9U 
                                                != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))));
    vlSelf->__PVT__div_unit__DOT__div_start = ((~ (IData)(vlSelf->__PVT__div_unit__DOT__div_busy)) 
                                               & (IData)(vlSelf->__PVT__div_unit__DOT__start_ff));
    vlSelf->__PVT__mem_addr = ((0x80000U & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])
                                ? (((QData)((IData)(
                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                                    << 0x2fU) | (((QData)((IData)(
                                                                  vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U])) 
                                                  << 0xfU) 
                                                 | ((QData)((IData)(
                                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                                                    >> 0x11U)))
                                : (((QData)((IData)(
                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                    << 0x2fU) | (((QData)((IData)(
                                                                  vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[7U])) 
                                                  << 0xfU) 
                                                 | ((QData)((IData)(
                                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                                                    >> 0x11U))));
    vlSelf->__PVT__immu__DOT__Translate = ((3U != (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                           & (0U != 
                                              (0xfU 
                                               & (IData)(
                                                         (vlSelf->__PVT__csr_file_inst__DOT__satp_reg 
                                                          >> 0x3cU)))));
    vlSelf->__PVT__TLBFlush = ((~ (IData)(vlSelf->__PVT__Exec_to_mem_prev)) 
                               & (IData)(vlSelf->__PVT__sfencevmaM));
    vlSelf->hptw__DOT____VdfgTmp_hccdf6906__0 = ((7U 
                                                  == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                 | ((5U 
                                                     == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                    | ((3U 
                                                        == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                       | (1U 
                                                          == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))));
    vlSelf->__PVT__trap_ret_mem = (IData)((0U != (0x300000U 
                                                  & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])));
    vlSelf->__PVT__csr_file_inst__DOT__msip = (1U & 
                                               ((~ (IData)(
                                                           (vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                                                            >> 1U))) 
                                                & vlSymsp->TOP__tb_top__DUT.__PVT__clint_inst__DOT__clint_inst__DOT__msip));
    vlSelf->__PVT__lsu_inst__DOT__ld_rob_id_o = (0x3fU 
                                                 & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                    [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][4U] 
                                                    >> 0x11U));
    vlSelf->__PVT__hptw__DOT__LeafPTE = (IData)((0ULL 
                                                 != 
                                                 (0xeULL 
                                                  & vlSelf->__PVT__PTE)));
    vlSelf->__PVT__dmmu__DOT__EffectivePrivilegeModeW 
        = (3U & ((1U & (IData)((vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                >> 0x11U))) ? (IData)(
                                                      (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                       >> 0xbU))
                  : (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)));
    vlSelf->__PVT__csr_file_inst__DOT__seip = ((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_s_ext_ff) 
                                               | (IData)(vlSelf->__PVT__csr_file_inst__DOT__mip_SEIP));
    vlSelf->__PVT__csr_file_inst__DOT__ssip = (1U & 
                                               ((IData)(vlSelf->__PVT__csr_file_inst__DOT__mip_SSIP) 
                                                | (vlSymsp->TOP__tb_top__DUT.__PVT__clint_inst__DOT__clint_inst__DOT__msip 
                                                   & (IData)(
                                                             (vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                                                              >> 1U)))));
    vlSelf->csr_file_inst__DOT____VdfgTmp_hf69412ca__0 
        = ((0U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
           | ((1U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
              & (IData)((vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                         >> 1U))));
    vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0 
        = (1U & ((3U != (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                 | (IData)((vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                            >> 3U))));
    vlSelf->__PVT__lsu_inst__DOT__ld_funct3_o = (7U 
                                                 & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                    [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][2U] 
                                                    >> 9U));
    vlSelf->__PVT__lsu_inst__DOT__st_fwd_bsel_o = (0xffU 
                                                   & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                      [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][2U] 
                                                      >> 1U));
    vlSelf->__PVT__lsu_inst__DOT__ld_addr_o = (((QData)((IData)(
                                                                vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][4U])) 
                                                << 0x34U) 
                                               | (((QData)((IData)(
                                                                   vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                   [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][3U])) 
                                                   << 0x14U) 
                                                  | ((QData)((IData)(
                                                                     vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                     [vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__head_ptr][2U])) 
                                                     >> 0xcU)));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0U] 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                           [0U]));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [1U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [1U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[0U] 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [0U]) | (IData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                      ? 0U : 0x9fU))));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[1U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [0U] >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [1U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [2U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [2U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[0U] 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [0U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[2U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [0U] >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [2U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [3U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [3U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[0U] 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [0U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[3U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [0U] >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [3U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [4U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [4U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[0U] 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [0U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[4U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [0U] >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [4U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [5U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [5U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[0U] 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [0U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[5U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [0U] >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [5U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [6U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [6U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[0U] 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [0U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[6U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [0U] >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [6U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [7U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [7U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[0U] 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [0U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[7U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [0U] >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [7U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [8U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [8U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[0U] 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [0U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x38U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[8U] 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                           [1U]));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [8U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [9U] >> 7U) & (1U 
                                                   == 
                                                   (3U 
                                                    & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                       [9U] 
                                                       >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[1U] 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [1U]) | (IData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                      ? 0U : 0x9fU))));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[9U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [1U] >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [9U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                    [0xaU] >> 7U) & 
                                   (1U == (3U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                 [0xaU] 
                                                 >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[1U] 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [1U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0xaU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [1U] >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0xaU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                      [0xbU] >> 7U) 
                                     & (1U == (3U & 
                                               (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                [0xbU] 
                                                >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[1U] 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [1U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0xbU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [1U] >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0xbU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                      [0xcU] >> 7U) 
                                     & (1U == (3U & 
                                               (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                [0xcU] 
                                                >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[1U] 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [1U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0xcU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [1U] >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0xcU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                      [0xdU] >> 7U) 
                                     & (1U == (3U & 
                                               (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                [0xdU] 
                                                >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[1U] 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [1U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0xdU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [1U] >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0xdU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                      [0xeU] >> 7U) 
                                     & (1U == (3U & 
                                               (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                [0xeU] 
                                                >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[1U] 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [1U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0xeU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [1U] >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0xeU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                      [0xfU] >> 7U) 
                                     & (1U == (3U & 
                                               (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                [0xfU] 
                                                >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[1U] 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [1U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0xfU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [1U] >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0xfU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                      [0x10U] >> 7U) 
                                     & (1U == (3U & 
                                               (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                [0x10U] 
                                                >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[1U] 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [1U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x38U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x10U] 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                           [2U]));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x10U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x11U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x11U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[2U] 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [2U]) | (IData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                      ? 0U : 0x9fU))));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x11U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [2U] >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x11U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x12U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x12U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[2U] 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [2U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x12U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [2U] >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x12U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x13U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x13U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[2U] 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [2U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x13U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [2U] >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x13U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x14U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x14U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[2U] 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [2U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x14U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [2U] >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x14U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x15U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x15U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[2U] 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [2U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x15U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [2U] >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x15U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x16U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x16U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[2U] 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [2U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x16U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [2U] >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x16U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x17U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x17U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[2U] 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [2U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x17U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [2U] >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x17U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x18U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x18U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[2U] 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [2U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x38U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x18U] 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                           [3U]));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x18U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x19U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x19U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[3U] 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [3U]) | (IData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                      ? 0U : 0x9fU))));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x19U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [3U] >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x19U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x1aU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x1aU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[3U] 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [3U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x1aU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [3U] >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x1aU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x1bU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x1bU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[3U] 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [3U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x1bU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [3U] >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x1bU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x1cU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x1cU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[3U] 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [3U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x1cU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [3U] >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x1cU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x1dU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x1dU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[3U] 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [3U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x1dU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [3U] >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x1dU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x1eU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x1eU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[3U] 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [3U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x1eU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [3U] >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x1eU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x1fU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x1fU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[3U] 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [3U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x1fU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [3U] >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x1fU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x20U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x20U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[3U] 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [3U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x38U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x20U] 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                           [4U]));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x20U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x21U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x21U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[4U] 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [4U]) | (IData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                      ? 0U : 0x9fU))));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x21U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [4U] >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x21U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x22U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x22U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[4U] 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [4U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x22U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [4U] >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x22U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x23U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x23U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[4U] 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [4U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x23U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [4U] >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x23U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x24U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x24U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[4U] 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [4U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x24U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [4U] >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x24U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x25U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x25U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[4U] 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [4U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x25U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [4U] >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x25U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x26U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x26U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[4U] 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [4U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x26U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [4U] >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x26U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x27U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x27U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[4U] 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [4U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x27U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [4U] >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x27U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x28U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x28U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[4U] 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [4U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x38U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x28U] 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                           [5U]));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x28U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x29U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x29U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[5U] 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [5U]) | (IData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                      ? 0U : 0x9fU))));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x29U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [5U] >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x29U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x2aU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x2aU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[5U] 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [5U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x2aU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [5U] >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x2aU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x2bU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x2bU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[5U] 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [5U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x2bU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [5U] >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x2bU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x2cU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x2cU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[5U] 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [5U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x2cU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [5U] >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x2cU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x2dU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x2dU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[5U] 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [5U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x2dU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [5U] >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x2dU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x2eU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x2eU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[5U] 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [5U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x2eU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [5U] >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x2eU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x2fU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x2fU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[5U] 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [5U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x2fU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [5U] >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x2fU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x30U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x30U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[5U] 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [5U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x38U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x30U] 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                           [6U]));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x30U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x31U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x31U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[6U] 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [6U]) | (IData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                      ? 0U : 0x9fU))));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x31U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [6U] >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x31U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x32U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x32U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[6U] 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [6U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x32U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [6U] >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x32U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x33U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x33U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[6U] 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [6U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x33U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [6U] >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x33U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x34U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x34U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[6U] 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [6U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x34U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [6U] >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x34U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x35U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x35U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[6U] 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [6U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x35U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [6U] >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x35U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x36U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x36U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[6U] 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [6U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x36U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [6U] >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x36U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x37U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x37U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[6U] 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [6U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x37U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [6U] >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x37U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x38U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x38U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[6U] 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [6U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x38U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x38U] 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                           [7U]));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x38U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x39U] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x39U] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[7U] 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [7U]) | (IData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                      ? 0U : 0x9fU))));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x39U] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [7U] >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x39U] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x3aU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x3aU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[7U] 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [7U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x3aU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [7U] >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x3aU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x3bU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x3bU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[7U] 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [7U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x3bU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [7U] >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x3bU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x3cU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x3cU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[7U] 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [7U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x3cU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [7U] >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x3cU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x3dU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x3dU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[7U] 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [7U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x3dU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [7U] >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x3dU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x3eU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x3eU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[7U] 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [7U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x3eU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [7U] >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = ((1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                  [0x3eU] >> 7U)) || ((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                       [0x3fU] >> 7U) 
                                      & (1U == (3U 
                                                & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                                   [0x3fU] 
                                                   >> 3U)))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[7U] 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [7U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG[0x3fU] 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                            [7U] >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked 
        = (1U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                 [0x3fU] >> 7U));
    vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask[7U] 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
            [7U]) | ((QData)((IData)(((IData)(vlSelf->__PVT__csr_file_inst__DOT__pmpncfg_locked)
                                       ? 0U : 0x9fU))) 
                     << 0x38U));
    vlSelf->__VdfgTmp_h83806094__0 = ((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellout__debug_top_inst__ar_en_o) 
                                      & (IData)(vlSymsp->TOP__tb_top__DUT.__Vcellout__debug_top_inst__ar_wr_o));
    if (vlSelf->__PVT__jalr_exe) {
        if (vlSelf->__PVT__jalr_exe) {
            vlSelf->__PVT__jump_base_pc_exe = (((QData)((IData)(
                                                                vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U])) 
                                                << 0x34U) 
                                               | (((QData)((IData)(
                                                                   vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U])) 
                                                   << 0x14U) 
                                                  | ((QData)((IData)(
                                                                     vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                                     >> 0xcU)));
        }
    } else {
        vlSelf->__PVT__jump_base_pc_exe = (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU])) 
                                            << 0x25U) 
                                           | (((QData)((IData)(
                                                               vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU])) 
                                               << 5U) 
                                              | ((QData)((IData)(
                                                                 vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                                 >> 0x1bU)));
    }
    vlSelf->__PVT__mul_result_mem = ((0U != (IData)(vlSelf->__PVT__mul_inst__DOT__final_funct3))
                                      ? (((QData)((IData)(
                                                          vlSelf->__PVT__mul_inst__DOT__final_product[3U])) 
                                          << 0x20U) 
                                         | (QData)((IData)(
                                                           vlSelf->__PVT__mul_inst__DOT__final_product[2U])))
                                      : (((QData)((IData)(
                                                          vlSelf->__PVT__mul_inst__DOT__final_product[1U])) 
                                          << 0x20U) 
                                         | (QData)((IData)(
                                                           vlSelf->__PVT__mul_inst__DOT__final_product[0U]))));
    vlSelf->__PVT__load_hazard = ((((0x1fU & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                              [0U][4U] 
                                              >> 0xcU)) 
                                    == (0x1fU & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                 >> 0x12U))) 
                                   & ((0U != (0x1fU 
                                              & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                 >> 0x12U))) 
                                      & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                      [0U][0U])) | 
                                  ((((0x1fU & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                               [0U][4U] 
                                               >> 0xcU)) 
                                     == (0x1fU & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                  >> 0x17U))) 
                                    & ((0U != (0x1fU 
                                               & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                  >> 0x17U))) 
                                       & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                       [0U][0U])) | 
                                   ((((0x1fU & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                [1U][4U] 
                                                >> 0xcU)) 
                                      == (0x1fU & (
                                                   vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                   >> 0x12U))) 
                                     & ((0U != (0x1fU 
                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                   >> 0x12U))) 
                                        & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                        [1U][0U])) 
                                    | ((((0x1fU & (
                                                   vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                   [1U][4U] 
                                                   >> 0xcU)) 
                                         == (0x1fU 
                                             & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                >> 0x17U))) 
                                        & ((0U != (0x1fU 
                                                   & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x17U))) 
                                           & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                           [1U][0U])) 
                                       | ((((0x1fU 
                                             & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                [2U][4U] 
                                                >> 0xcU)) 
                                            == (0x1fU 
                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                   >> 0x12U))) 
                                           & ((0U != 
                                               (0x1fU 
                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                   >> 0x12U))) 
                                              & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                              [2U][0U])) 
                                          | ((((0x1fU 
                                                & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                   [2U][4U] 
                                                   >> 0xcU)) 
                                               == (0x1fU 
                                                   & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x17U))) 
                                              & ((0U 
                                                  != 
                                                  (0x1fU 
                                                   & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x17U))) 
                                                 & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                 [2U][0U])) 
                                             | ((((0x1fU 
                                                   & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                      [3U][4U] 
                                                      >> 0xcU)) 
                                                  == 
                                                  (0x1fU 
                                                   & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x12U))) 
                                                 & ((0U 
                                                     != 
                                                     (0x1fU 
                                                      & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                         >> 0x12U))) 
                                                    & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                    [3U][0U])) 
                                                | ((((0x1fU 
                                                      & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                         [3U][4U] 
                                                         >> 0xcU)) 
                                                     == 
                                                     (0x1fU 
                                                      & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                         >> 0x17U))) 
                                                    & ((0U 
                                                        != 
                                                        (0x1fU 
                                                         & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                            >> 0x17U))) 
                                                       & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                       [3U][0U])) 
                                                   | ((((0x1fU 
                                                         & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                            [4U][4U] 
                                                            >> 0xcU)) 
                                                        == 
                                                        (0x1fU 
                                                         & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                            >> 0x12U))) 
                                                       & ((0U 
                                                           != 
                                                           (0x1fU 
                                                            & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                               >> 0x12U))) 
                                                          & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                          [4U][0U])) 
                                                      | ((((0x1fU 
                                                            & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                               [4U][4U] 
                                                               >> 0xcU)) 
                                                           == 
                                                           (0x1fU 
                                                            & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                               >> 0x17U))) 
                                                          & ((0U 
                                                              != 
                                                              (0x1fU 
                                                               & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                  >> 0x17U))) 
                                                             & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                             [4U][0U])) 
                                                         | ((((0x1fU 
                                                               & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                  [5U][4U] 
                                                                  >> 0xcU)) 
                                                              == 
                                                              (0x1fU 
                                                               & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                  >> 0x12U))) 
                                                             & ((0U 
                                                                 != 
                                                                 (0x1fU 
                                                                  & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                     >> 0x12U))) 
                                                                & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                [5U][0U])) 
                                                            | ((((0x1fU 
                                                                  & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                     [5U][4U] 
                                                                     >> 0xcU)) 
                                                                 == 
                                                                 (0x1fU 
                                                                  & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                     >> 0x17U))) 
                                                                & ((0U 
                                                                    != 
                                                                    (0x1fU 
                                                                     & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                        >> 0x17U))) 
                                                                   & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                   [5U][0U])) 
                                                               | ((((0x1fU 
                                                                     & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                        [6U][4U] 
                                                                        >> 0xcU)) 
                                                                    == 
                                                                    (0x1fU 
                                                                     & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                        >> 0x12U))) 
                                                                   & ((0U 
                                                                       != 
                                                                       (0x1fU 
                                                                        & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                           >> 0x12U))) 
                                                                      & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                      [6U][0U])) 
                                                                  | ((((0x1fU 
                                                                        & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                           [6U][4U] 
                                                                           >> 0xcU)) 
                                                                       == 
                                                                       (0x1fU 
                                                                        & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                           >> 0x17U))) 
                                                                      & ((0U 
                                                                          != 
                                                                          (0x1fU 
                                                                           & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                              >> 0x17U))) 
                                                                         & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                         [6U][0U])) 
                                                                     | ((((0x1fU 
                                                                           & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                              [7U][4U] 
                                                                              >> 0xcU)) 
                                                                          == 
                                                                          (0x1fU 
                                                                           & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                              >> 0x12U))) 
                                                                         & ((0U 
                                                                             != 
                                                                             (0x1fU 
                                                                              & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x12U))) 
                                                                            & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                            [7U][0U])) 
                                                                        | ((((0x1fU 
                                                                              & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                                [7U][4U] 
                                                                                >> 0xcU)) 
                                                                             == 
                                                                             (0x1fU 
                                                                              & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                            & ((0U 
                                                                                != 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                               & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                               [7U][0U])) 
                                                                           | ((((0x1fU 
                                                                                & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                                                >> 0x19U)) 
                                                                                == 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x12U))) 
                                                                               & ((0U 
                                                                                != 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x12U))) 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__do_enq))) 
                                                                              | (((0x1fU 
                                                                                & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                                                >> 0x19U)) 
                                                                                == 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                                & ((0U 
                                                                                != 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__do_enq))))))))))))))))))));
    vlSelf->__PVT__div_unit__DOT__b_neg = ((IData)(vlSelf->__PVT__div_unit__DOT__is_signed) 
                                           & (IData)(
                                                     (vlSelf->__PVT__div_unit__DOT__rs2_q 
                                                      >> 0x3fU)));
    vlSelf->__PVT__div_unit__DOT__b_neg_w = ((IData)(vlSelf->__PVT__div_unit__DOT__is_signed) 
                                             & (IData)(
                                                       (vlSelf->__PVT__div_unit__DOT__rs2_q 
                                                        >> 0x1fU)));
    vlSelf->__PVT__div_unit__DOT__a_neg = ((IData)(vlSelf->__PVT__div_unit__DOT__is_signed) 
                                           & (IData)(
                                                     (vlSelf->__PVT__div_unit__DOT__rs1_q 
                                                      >> 0x3fU)));
    vlSelf->__PVT__div_unit__DOT__a_neg_w = ((IData)(vlSelf->__PVT__div_unit__DOT__is_signed) 
                                             & (IData)(
                                                       (vlSelf->__PVT__div_unit__DOT__rs1_q 
                                                        >> 0x1fU)));
    vlSelf->__PVT__alu_inst__DOT__zip_o = 0U;
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xfffffff8U 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((4U & 
                                               ((IData)(
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         >> 1U)) 
                                                << 2U)) 
                                              | ((2U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x10U)) 
                                                     << 1U)) 
                                                 | (1U 
                                                    & (IData)(vlSelf->__PVT__alu_op1_exe)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xffffffc7U 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x20U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x12U)) 
                                                  << 5U)) 
                                              | ((0x10U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 2U)) 
                                                     << 4U)) 
                                                 | (8U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x11U)) 
                                                       << 3U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xfffffe3fU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x100U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 4U)) 
                                                  << 8U)) 
                                              | ((0x80U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x13U)) 
                                                     << 7U)) 
                                                 | (0x40U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 3U)) 
                                                       << 6U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xfffff1ffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x800U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x15U)) 
                                                  << 0xbU)) 
                                              | ((0x400U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 5U)) 
                                                     << 0xaU)) 
                                                 | (0x200U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x14U)) 
                                                       << 9U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xffff8fffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x4000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 7U)) 
                                                  << 0xeU)) 
                                              | ((0x2000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x16U)) 
                                                     << 0xdU)) 
                                                 | (0x1000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 6U)) 
                                                       << 0xcU)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xfffc7fffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x20000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x18U)) 
                                                  << 0x11U)) 
                                              | ((0x10000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 8U)) 
                                                     << 0x10U)) 
                                                 | (0x8000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x17U)) 
                                                       << 0xfU)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xffe3ffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x100000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0xaU)) 
                                                  << 0x14U)) 
                                              | ((0x80000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x19U)) 
                                                     << 0x13U)) 
                                                 | (0x40000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 9U)) 
                                                       << 0x12U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xff1fffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x800000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x1bU)) 
                                                  << 0x17U)) 
                                              | ((0x400000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0xbU)) 
                                                     << 0x16U)) 
                                                 | (0x200000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x1aU)) 
                                                       << 0x15U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xf8ffffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x4000000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0xdU)) 
                                                  << 0x1aU)) 
                                              | ((0x2000000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x1cU)) 
                                                     << 0x19U)) 
                                                 | (0x1000000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0xcU)) 
                                                       << 0x18U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xc7ffffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x20000000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x1eU)) 
                                                  << 0x1dU)) 
                                              | ((0x10000000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0xeU)) 
                                                     << 0x1cU)) 
                                                 | (0x8000000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x1dU)) 
                                                       << 0x1bU)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0x3fffffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | (((IData)(
                                                       (vlSelf->__PVT__alu_op1_exe 
                                                        >> 0x1fU)) 
                                               << 0x1fU) 
                                              | (0x40000000U 
                                                 & ((IData)(
                                                            (vlSelf->__PVT__alu_op1_exe 
                                                             >> 0xfU)) 
                                                    << 0x1eU))));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = 0U;
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffffeU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (1U 
                                                & (IData)(vlSelf->__PVT__alu_op1_exe)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffeffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x10000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 1U)) 
                                                   << 0x10U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffffdU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (2U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 2U)) 
                                                   << 1U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffdffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x20000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 3U)) 
                                                   << 0x11U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffffbU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (4U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 4U)) 
                                                   << 2U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffbffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x40000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 5U)) 
                                                   << 0x12U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffff7U 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (8U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 6U)) 
                                                   << 3U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfff7ffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x80000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 7U)) 
                                                   << 0x13U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffffefU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x10U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 8U)) 
                                                   << 4U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffefffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x100000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 9U)) 
                                                   << 0x14U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffffdfU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x20U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xaU)) 
                                                   << 5U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffdfffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x200000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xbU)) 
                                                   << 0x15U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffffbfU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x40U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xcU)) 
                                                   << 6U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffbfffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x400000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xdU)) 
                                                   << 0x16U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffff7fU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x80U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xeU)) 
                                                   << 7U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xff7fffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x800000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xfU)) 
                                                   << 0x17U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffeffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x100U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x10U)) 
                                                   << 8U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfeffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x1000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x11U)) 
                                                   << 0x18U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffdffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x200U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x12U)) 
                                                   << 9U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfdffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x2000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x13U)) 
                                                   << 0x19U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffbffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x400U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x14U)) 
                                                   << 0xaU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfbffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x4000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x15U)) 
                                                   << 0x1aU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffff7ffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x800U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x16U)) 
                                                   << 0xbU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xf7ffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x8000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x17U)) 
                                                   << 0x1bU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffefffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x1000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x18U)) 
                                                   << 0xcU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xefffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x10000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x19U)) 
                                                   << 0x1cU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffdfffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x2000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1aU)) 
                                                   << 0xdU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xdfffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x20000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1bU)) 
                                                   << 0x1dU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffbfffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x4000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1cU)) 
                                                   << 0xeU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xbfffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x40000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1dU)) 
                                                   << 0x1eU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffff7fffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x8000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1eU)) 
                                                   << 0xfU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0x7fffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | ((IData)(
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         >> 0x1fU)) 
                                                << 0x1fU));
    vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product = 0ULL;
    if ((1U & (IData)(vlSelf->__PVT__alu_op2_exe))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ (QData)((IData)(vlSelf->__PVT__alu_op1_exe)));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 1U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 1U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 2U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 2U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 3U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 3U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 4U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 4U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 5U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 5U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 6U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 6U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 7U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 7U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 8U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 8U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 9U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 9U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xaU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xaU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xbU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xbU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xcU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xcU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xdU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xdU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xeU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xeU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xfU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xfU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x10U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x10U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x11U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x11U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x12U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x12U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x13U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x13U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x14U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x14U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x15U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x15U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x16U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x16U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x17U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x17U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x18U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x18U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x19U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x19U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1aU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1aU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1bU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1bU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1cU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1cU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1dU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1dU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1eU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1eU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1fU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1fU));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result = 0U;
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)(vlSelf->__PVT__alu_op2_exe));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xfffffff0U & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xfU & (IData)((vlSelf->__PVT__alu_op1_exe 
                                  >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U))))));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 4U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xffffff0fU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf0U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                    >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                           << 4U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 8U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xfffff0ffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf00U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                     >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                            << 8U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0xcU)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xffff0fffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                      >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                             << 0xcU)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0x10U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xfff0ffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf0000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                       >> (0x1fU & 
                                           VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                              << 0x10U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0x14U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xff0fffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf00000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                        >> (0x1fU & 
                                            VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                               << 0x14U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0x18U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xf0ffffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf000000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                         >> (0x1fU 
                                             & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                                << 0x18U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0x1cU)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xfffffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | ((IData)((vlSelf->__PVT__alu_op1_exe 
                           >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                  << 0x1cU));
    }
    vlSelf->__PVT__alu_inst__DOT__xperm4_o = vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result;
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result = 0U;
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index 
        = (0xffU & (IData)(vlSelf->__PVT__alu_op2_exe));
    if ((4U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result 
            = ((0xffffff00U & vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result) 
               | (0xffU & (IData)((vlSelf->__PVT__alu_op1_exe 
                                   >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index), 3U))))));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index 
        = (0xffU & (IData)((vlSelf->__PVT__alu_op2_exe 
                            >> 8U)));
    if ((4U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result 
            = ((0xffff00ffU & vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result) 
               | (0xff00U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                      >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index), 3U)))) 
                             << 8U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index 
        = (0xffU & (IData)((vlSelf->__PVT__alu_op2_exe 
                            >> 0x10U)));
    if ((4U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result 
            = ((0xff00ffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result) 
               | (0xff0000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                        >> (0x1fU & 
                                            VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index), 3U)))) 
                               << 0x10U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index 
        = (0xffU & (IData)((vlSelf->__PVT__alu_op2_exe 
                            >> 0x18U)));
    if ((4U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result 
            = ((0xffffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result) 
               | ((IData)((vlSelf->__PVT__alu_op1_exe 
                           >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index), 3U)))) 
                  << 0x18U));
    }
    vlSelf->__PVT__alu_inst__DOT__xperm8_o = vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result;
    vlSelf->__PVT__alu_inst__DOT__brev8_o = ((([&]() {
                    vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b 
                        = (0xffU & (IData)((vlSelf->__PVT__alu_op1_exe 
                                            >> 0x18U)));
                    vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout 
                        = ((0xf8U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout)) 
                           | ((4U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                     >> 3U)) | ((2U 
                                                 & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                    >> 5U)) 
                                                | (1U 
                                                   & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                      >> 7U)))));
                    vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout 
                        = ((0xc7U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout)) 
                           | ((0x20U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                        << 3U)) | (
                                                   (0x10U 
                                                    & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                       << 1U)) 
                                                   | (8U 
                                                      & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                         >> 1U)))));
                    vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout 
                        = ((0x3fU & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout)) 
                           | ((0x80U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                        << 7U)) | (0x40U 
                                                   & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                      << 5U))));
                }(), (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout)) 
                                              << 0x18U) 
                                             | ((([&]() {
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b 
                            = (0xffU & (IData)((vlSelf->__PVT__alu_op1_exe 
                                                >> 0x10U)));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout 
                            = ((0xf8U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout)) 
                               | ((4U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                         >> 3U)) | 
                                  ((2U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                          >> 5U)) | 
                                   (1U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                          >> 7U)))));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout 
                            = ((0xc7U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout)) 
                               | ((0x20U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                            << 3U)) 
                                  | ((0x10U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                               << 1U)) 
                                     | (8U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                              >> 1U)))));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout 
                            = ((0x3fU & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout)) 
                               | ((0x80U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                            << 7U)) 
                                  | (0x40U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                              << 5U))));
                    }(), (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout)) 
                                                 << 0x10U) 
                                                | ((([&]() {
                            vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b 
                                = (0xffU & (IData)(
                                                   (vlSelf->__PVT__alu_op1_exe 
                                                    >> 8U)));
                            vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout 
                                = ((0xf8U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout)) 
                                   | ((4U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                             >> 3U)) 
                                      | ((2U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                >> 5U)) 
                                         | (1U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                  >> 7U)))));
                            vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout 
                                = ((0xc7U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout)) 
                                   | ((0x20U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                << 3U)) 
                                      | ((0x10U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                   << 1U)) 
                                         | (8U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                  >> 1U)))));
                            vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout 
                                = ((0x3fU & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout)) 
                                   | ((0x80U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                << 7U)) 
                                      | (0x40U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                  << 5U))));
                        }(), (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout)) 
                                                    << 8U) 
                                                   | ([&]() {
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b 
                            = (0xffU & (IData)(vlSelf->__PVT__alu_op1_exe));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout 
                            = ((0xf8U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout)) 
                               | ((4U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                         >> 3U)) | 
                                  ((2U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                          >> 5U)) | 
                                   (1U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                          >> 7U)))));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout 
                            = ((0xc7U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout)) 
                               | ((0x20U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                            << 3U)) 
                                  | ((0x10U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                               << 1U)) 
                                     | (8U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                              >> 1U)))));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout 
                            = ((0x3fU & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout)) 
                               | ((0x80U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                            << 7U)) 
                                  | (0x40U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                              << 5U))));
                        vlSelf->__PVT__alu_inst__DOT__u_brev8__DOT__reverse8__Vstatic__j = 8U;
                    }(), (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout)))));
    vlSelf->__PVT__div_busy = ((IData)(vlSelf->__PVT__div_unit__DOT__div_busy) 
                               | (IData)(vlSelf->__PVT__div_unit__DOT__div_start));
    __Vtableidx3 = ((0x1cU & ((IData)(vlSelf->__PVT__mem_addr) 
                              << 2U)) | (3U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                               >> 0x16U)));
    vlSelf->__PVT__lsu_inst__DOT__ld_bsel = Vtb_top__ConstPool__TABLE_habb939b6_0
        [__Vtableidx3];
    vlSelf->__PVT__lsu_inst__DOT__store_alignment_unit__DOT__wsel_temp 
        = (0xffU & ((((IData)(1U) << (7U & (IData)(vlSelf->__PVT__mem_addr))) 
                     & (- (IData)((1U & ((IData)(1U) 
                                         << (3U & (
                                                   vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                   >> 0x16U))))))) 
                    | ((((0x80U & (((IData)(1U) << 
                                    (3U & (IData)((vlSelf->__PVT__mem_addr 
                                                   >> 1U)))) 
                                   << 4U)) | ((0x60U 
                                               & (((IData)(1U) 
                                                   << 
                                                   (3U 
                                                    & (IData)(
                                                              (vlSelf->__PVT__mem_addr 
                                                               >> 1U)))) 
                                                  << 3U)) 
                                              | ((0x18U 
                                                  & (((IData)(1U) 
                                                      << 
                                                      (3U 
                                                       & (IData)(
                                                                 (vlSelf->__PVT__mem_addr 
                                                                  >> 1U)))) 
                                                     << 2U)) 
                                                 | ((6U 
                                                     & (((IData)(1U) 
                                                         << 
                                                         (3U 
                                                          & (IData)(
                                                                    (vlSelf->__PVT__mem_addr 
                                                                     >> 1U)))) 
                                                        << 1U)) 
                                                    | (1U 
                                                       & ((IData)(1U) 
                                                          << 
                                                          (3U 
                                                           & (IData)(
                                                                     (vlSelf->__PVT__mem_addr 
                                                                      >> 1U))))))))) 
                        & (- (IData)((1U & (((IData)(1U) 
                                             << (3U 
                                                 & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                    >> 0x16U))) 
                                            >> 1U))))) 
                       | ((((0x80U & (((IData)(1U) 
                                       << (1U & (IData)(
                                                        (vlSelf->__PVT__mem_addr 
                                                         >> 2U)))) 
                                      << 6U)) | ((0x40U 
                                                  & (((IData)(1U) 
                                                      << 
                                                      (1U 
                                                       & (IData)(
                                                                 (vlSelf->__PVT__mem_addr 
                                                                  >> 2U)))) 
                                                     << 5U)) 
                                                 | ((0x20U 
                                                     & (((IData)(1U) 
                                                         << 
                                                         (1U 
                                                          & (IData)(
                                                                    (vlSelf->__PVT__mem_addr 
                                                                     >> 2U)))) 
                                                        << 4U)) 
                                                    | ((0x18U 
                                                        & (((IData)(1U) 
                                                            << 
                                                            (1U 
                                                             & (IData)(
                                                                       (vlSelf->__PVT__mem_addr 
                                                                        >> 2U)))) 
                                                           << 3U)) 
                                                       | (7U 
                                                          & (- (IData)(
                                                                       (1U 
                                                                        & ((IData)(1U) 
                                                                           << 
                                                                           (1U 
                                                                            & (IData)(
                                                                                (vlSelf->__PVT__mem_addr 
                                                                                >> 2U)))))))))))) 
                           & (- (IData)((1U & (((IData)(1U) 
                                                << 
                                                (3U 
                                                 & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                    >> 0x16U))) 
                                               >> 2U))))) 
                          | (- (IData)((1U & (((IData)(1U) 
                                               << (3U 
                                                   & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                      >> 0x16U))) 
                                              >> 3U))))))));
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp 
        = (0xffU & (((- (IData)((((0x1fffffffffffffffULL 
                                   & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [0U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [0U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [0U][2U])) 
                                        >> 0xfU)))) 
                                  == (vlSelf->__PVT__mem_addr 
                                      >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                 [0U][0U]))) & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                 [0U][0U] 
                                                 << 0x1cU) 
                                                | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                   [0U][0U] 
                                                   >> 4U))) 
                    | (((- (IData)((((0x1fffffffffffffffULL 
                                      & (((QData)((IData)(
                                                          vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                          [1U][4U])) 
                                          << 0x31U) 
                                         | (((QData)((IData)(
                                                             vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                             [1U][3U])) 
                                             << 0x11U) 
                                            | ((QData)((IData)(
                                                               vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                               [1U][2U])) 
                                               >> 0xfU)))) 
                                     == (vlSelf->__PVT__mem_addr 
                                         >> 3U)) & 
                                    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                    [1U][0U]))) & (
                                                   (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                    [1U][0U] 
                                                    << 0x1cU) 
                                                   | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                      [1U][0U] 
                                                      >> 4U))) 
                       | (((- (IData)((((0x1fffffffffffffffULL 
                                         & (((QData)((IData)(
                                                             vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                             [2U][4U])) 
                                             << 0x31U) 
                                            | (((QData)((IData)(
                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                [2U][3U])) 
                                                << 0x11U) 
                                               | ((QData)((IData)(
                                                                  vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                  [2U][2U])) 
                                                  >> 0xfU)))) 
                                        == (vlSelf->__PVT__mem_addr 
                                            >> 3U)) 
                                       & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                       [2U][0U]))) 
                           & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                               [2U][0U] << 0x1cU) | 
                              (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                               [2U][0U] >> 4U))) | 
                          (((- (IData)((((0x1fffffffffffffffULL 
                                          & (((QData)((IData)(
                                                              vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                              [3U][4U])) 
                                              << 0x31U) 
                                             | (((QData)((IData)(
                                                                 vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                 [3U][3U])) 
                                                 << 0x11U) 
                                                | ((QData)((IData)(
                                                                   vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                   [3U][2U])) 
                                                   >> 0xfU)))) 
                                         == (vlSelf->__PVT__mem_addr 
                                             >> 3U)) 
                                        & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                        [3U][0U]))) 
                            & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                [3U][0U] << 0x1cU) 
                               | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                  [3U][0U] >> 4U))) 
                           | (((- (IData)((((0x1fffffffffffffffULL 
                                             & (((QData)((IData)(
                                                                 vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                 [4U][4U])) 
                                                 << 0x31U) 
                                                | (((QData)((IData)(
                                                                    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                    [4U][3U])) 
                                                    << 0x11U) 
                                                   | ((QData)((IData)(
                                                                      vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                      [4U][2U])) 
                                                      >> 0xfU)))) 
                                            == (vlSelf->__PVT__mem_addr 
                                                >> 3U)) 
                                           & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                           [4U][0U]))) 
                               & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                   [4U][0U] << 0x1cU) 
                                  | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                     [4U][0U] >> 4U))) 
                              | (((- (IData)((((0x1fffffffffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                    [5U][4U])) 
                                                    << 0x31U) 
                                                   | (((QData)((IData)(
                                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                       [5U][3U])) 
                                                       << 0x11U) 
                                                      | ((QData)((IData)(
                                                                         vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                         [5U][2U])) 
                                                         >> 0xfU)))) 
                                               == (vlSelf->__PVT__mem_addr 
                                                   >> 3U)) 
                                              & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                              [5U][0U]))) 
                                  & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                      [5U][0U] << 0x1cU) 
                                     | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                        [5U][0U] >> 4U))) 
                                 | (((- (IData)((((0x1fffffffffffffffULL 
                                                   & (((QData)((IData)(
                                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                       [6U][4U])) 
                                                       << 0x31U) 
                                                      | (((QData)((IData)(
                                                                          vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                          [6U][3U])) 
                                                          << 0x11U) 
                                                         | ((QData)((IData)(
                                                                            vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                            [6U][2U])) 
                                                            >> 0xfU)))) 
                                                  == 
                                                  (vlSelf->__PVT__mem_addr 
                                                   >> 3U)) 
                                                 & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                 [6U][0U]))) 
                                     & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                         [6U][0U] << 0x1cU) 
                                        | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                           [6U][0U] 
                                           >> 4U))) 
                                    | ((- (IData)((
                                                   ((0x1fffffffffffffffULL 
                                                     & (((QData)((IData)(
                                                                         vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                         [7U][4U])) 
                                                         << 0x31U) 
                                                        | (((QData)((IData)(
                                                                            vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                            [7U][3U])) 
                                                            << 0x11U) 
                                                           | ((QData)((IData)(
                                                                              vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                              [7U][2U])) 
                                                              >> 0xfU)))) 
                                                    == 
                                                    (vlSelf->__PVT__mem_addr 
                                                     >> 3U)) 
                                                   & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                   [7U][0U]))) 
                                       & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                           [7U][0U] 
                                           << 0x1cU) 
                                          | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                             [7U][0U] 
                                             >> 4U)))))))))));
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[0U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [0U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [0U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [0U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [0U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[1U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [1U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [1U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [1U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [1U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[2U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [2U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [2U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [2U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [2U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[3U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [3U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [3U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [3U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [3U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[4U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [4U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [4U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [4U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [4U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[5U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [5U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [5U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [5U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [5U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[6U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [6U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [6U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [6U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [6U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[7U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [7U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [7U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [7U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [7U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[0U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [0U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [0U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [0U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [0U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[1U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [1U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [1U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [1U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [1U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[2U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [2U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [2U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [2U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [2U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[3U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [3U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [3U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [3U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [3U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[4U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [4U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [4U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [4U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [4U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[5U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [5U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [5U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [5U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [5U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[6U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [6U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [6U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [6U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [6U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[7U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [7U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [7U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [7U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [7U][0U]);
    vlSelf->__PVT__hptw__DOT__ValidNonLeafPTE = (1U 
                                                 & ((~ (IData)(vlSelf->__PVT__hptw__DOT__LeafPTE)) 
                                                    & (IData)(vlSelf->__PVT__PTE)));
    vlSelf->__PVT__dmmu__DOT__Translate = ((~ ((9U 
                                                != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                               | (3U 
                                                  == (IData)(vlSelf->__PVT__dmmu__DOT__EffectivePrivilegeModeW)))) 
                                           & (0U != 
                                              (0xfU 
                                               & (IData)(
                                                         (vlSelf->__PVT__csr_file_inst__DOT__satp_reg 
                                                          >> 0x3cU)))));
    vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode 
        = ((IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)
            ? (IData)(vlSelf->__PVT__dmmu__DOT__EffectivePrivilegeModeW)
            : (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl));
    vlSelf->__PVT__csr_file_inst__DOT__mip_reg = (QData)((IData)(
                                                                 (((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_m_ext_ff) 
                                                                   << 0xbU) 
                                                                  | (((IData)(vlSelf->__PVT__csr_file_inst__DOT__seip) 
                                                                      << 9U) 
                                                                     | (((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_m_timer_ff) 
                                                                         << 7U) 
                                                                        | (((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_s_timer_ff) 
                                                                            << 5U) 
                                                                           | (((IData)(vlSelf->__PVT__csr_file_inst__DOT__msip) 
                                                                               << 3U) 
                                                                              | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__ssip) 
                                                                                << 1U))))))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_S 
        = ((IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_hf69412ca__0) 
           & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 1U)) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                           >> 1U)) 
                                  & (IData)(vlSelf->__PVT__csr_file_inst__DOT__ssip))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_S 
        = ((IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_hf69412ca__0) 
           & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 5U)) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                           >> 5U)) 
                                  & (IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_s_timer_ff))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_S 
        = ((IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_hf69412ca__0) 
           & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 9U)) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                           >> 9U)) 
                                  & (IData)(vlSelf->__PVT__csr_file_inst__DOT__seip))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_m_soft_M 
        = ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                    >> 3U)) & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__msip) 
                               & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0)));
    vlSelf->__PVT__csr_file_inst__DOT__valid_m_timer_M 
        = ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                    >> 7U)) & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_m_timer_ff) 
                               & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0)));
    vlSelf->__PVT__csr_file_inst__DOT__valid_m_ext_M 
        = ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                    >> 0xbU)) & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_m_ext_ff) 
                                 & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0)));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_M 
        = ((~ (IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 9U))) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                            >> 9U)) 
                                   & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__seip) 
                                      & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_M 
        = ((~ (IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 1U))) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                            >> 1U)) 
                                   & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__ssip) 
                                      & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_M 
        = ((~ (IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 5U))) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                            >> 5U)) 
                                   & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_s_timer_ff) 
                                      & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0))));
    __Vtableidx4 = ((0x1cU & ((IData)(vlSelf->__PVT__lsu_inst__DOT__ld_addr_o) 
                              << 2U)) | (3U & (IData)(vlSelf->__PVT__lsu_inst__DOT__ld_funct3_o)));
    vlSelf->__PVT__lsu_inst__DOT__head_ld_bsel = Vtb_top__ConstPool__TABLE_habb939b6_0
        [__Vtableidx4];
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSelf->__Vcellout__csr_file_inst__PMPCFG_ARRAY_REGW[__Vilp] 
            = vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [1U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[1U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [1U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [2U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[2U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [2U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [3U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[3U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [3U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [4U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[4U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [4U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [5U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[5U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [5U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [6U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[6U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [6U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [7U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[7U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [7U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [8U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[8U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [8U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [9U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[9U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [9U]) ? (3ULL | (0xfffffffffffffffcULL 
                             & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0xaU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0xaU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0xaU]) ? (3ULL | (0xfffffffffffffffcULL 
                               & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0xbU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0xbU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0xbU]) ? (3ULL | (0xfffffffffffffffcULL 
                               & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0xcU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0xcU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0xcU]) ? (3ULL | (0xfffffffffffffffcULL 
                               & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0xdU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0xdU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0xdU]) ? (3ULL | (0xfffffffffffffffcULL 
                               & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0xeU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0xeU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0xeU]) ? (3ULL | (0xfffffffffffffffcULL 
                               & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0xfU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0xfU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0xfU]) ? (3ULL | (0xfffffffffffffffcULL 
                               & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x10U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x10U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x10U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x11U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x11U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x11U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x12U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x12U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x12U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x13U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x13U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x13U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x14U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x14U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x14U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x15U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x15U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x15U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x16U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x16U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x16U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x17U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x17U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x17U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x18U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x18U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x18U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x19U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x19U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x19U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x1aU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x1aU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x1aU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x1bU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x1bU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x1bU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x1cU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x1cU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x1cU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x1dU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x1dU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x1dU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x1eU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x1eU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x1eU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x1fU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x1fU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x1fU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x20U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x20U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x20U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x21U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x21U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x21U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x22U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x22U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x22U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x23U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x23U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x23U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x24U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x24U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x24U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x25U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x25U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x25U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x26U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x26U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x26U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x27U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x27U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x27U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x28U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x28U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x28U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x29U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x29U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x29U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x2aU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x2aU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x2aU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x2bU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x2bU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x2bU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x2cU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x2cU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x2cU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x2dU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x2dU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x2dU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x2eU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x2eU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x2eU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x2fU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x2fU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x2fU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x30U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x30U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x30U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x31U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x31U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x31U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x32U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x32U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x32U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x33U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x33U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x33U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x34U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x34U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x34U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x35U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x35U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x35U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x36U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x36U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x36U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x37U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x37U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x37U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x38U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x38U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x38U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x39U];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x39U] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x39U]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x3aU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x3aU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x3aU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x3bU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x3bU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x3bU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x3cU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x3cU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x3cU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x3dU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x3dU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x3dU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x3eU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x3eU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x3eU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val 
        = vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_reg
        [0x3fU];
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view[0x3fU] 
        = ((0x10U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
            [0x3fU]) ? (3ULL | (0xfffffffffffffffcULL 
                                & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val))
            : (0xfffffffffffffff8ULL & vlSelf->__PVT__csr_file_inst__DOT__unnamedblk3__DOT__unnamedblk4__DOT__raw_val));
    __Vtemp_78[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__rs2_q);
    __Vtemp_78[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__rs2_q 
                              >> 0x20U));
    __Vtemp_78[2U] = 0U;
    VL_NEGATE_W(3, __Vtemp_79, __Vtemp_78);
    if ((((~ (IData)(vlSelf->__PVT__div_unit__DOT__is_word_q)) 
          & (IData)(vlSelf->__PVT__div_unit__DOT__b_neg)) 
         | ((IData)(vlSelf->__PVT__div_unit__DOT__b_neg_w) 
            & (IData)(vlSelf->__PVT__div_unit__DOT__is_word_q)))) {
        vlSelf->__PVT__div_unit__DOT__b_abs_tmp[0U] 
            = __Vtemp_79[0U];
        vlSelf->__PVT__div_unit__DOT__b_abs_tmp[1U] 
            = __Vtemp_79[1U];
        vlSelf->__PVT__div_unit__DOT__b_abs_tmp[2U] 
            = (1U & __Vtemp_79[2U]);
    } else {
        vlSelf->__PVT__div_unit__DOT__b_abs_tmp[0U] 
            = (IData)(vlSelf->__PVT__div_unit__DOT__rs2_q);
        vlSelf->__PVT__div_unit__DOT__b_abs_tmp[1U] 
            = (IData)((vlSelf->__PVT__div_unit__DOT__rs2_q 
                       >> 0x20U));
        vlSelf->__PVT__div_unit__DOT__b_abs_tmp[2U] = 0U;
    }
    __Vtemp_84[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__div_quotient);
    __Vtemp_84[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__div_quotient 
                              >> 0x20U));
    __Vtemp_84[2U] = 0U;
    VL_NEGATE_W(3, __Vtemp_85, __Vtemp_84);
    if ((((~ (IData)(vlSelf->__PVT__div_unit__DOT__is_word_q)) 
          & ((IData)(vlSelf->__PVT__div_unit__DOT__is_rem)
              ? (IData)(vlSelf->__PVT__div_unit__DOT__a_neg)
              : ((IData)(vlSelf->__PVT__div_unit__DOT__a_neg) 
                 ^ (IData)(vlSelf->__PVT__div_unit__DOT__b_neg)))) 
         | ((IData)(vlSelf->__PVT__div_unit__DOT__is_word_q) 
            & ((IData)(vlSelf->__PVT__div_unit__DOT__is_rem)
                ? (IData)(vlSelf->__PVT__div_unit__DOT__a_neg_w)
                : ((IData)(vlSelf->__PVT__div_unit__DOT__a_neg_w) 
                   ^ (IData)(vlSelf->__PVT__div_unit__DOT__b_neg_w)))))) {
        vlSelf->__PVT__div_unit__DOT__quotient_tmp[0U] 
            = __Vtemp_85[0U];
        vlSelf->__PVT__div_unit__DOT__quotient_tmp[1U] 
            = __Vtemp_85[1U];
        vlSelf->__PVT__div_unit__DOT__quotient_tmp[2U] 
            = (1U & __Vtemp_85[2U]);
    } else {
        vlSelf->__PVT__div_unit__DOT__quotient_tmp[0U] 
            = (IData)(vlSelf->__PVT__div_unit__DOT__div_quotient);
        vlSelf->__PVT__div_unit__DOT__quotient_tmp[1U] 
            = (IData)((vlSelf->__PVT__div_unit__DOT__div_quotient 
                       >> 0x20U));
        vlSelf->__PVT__div_unit__DOT__quotient_tmp[2U] = 0U;
    }
    div_unit__DOT____VdfgTmp_hc2ba8d26__0 = (((~ (IData)(vlSelf->__PVT__div_unit__DOT__is_word_q)) 
                                              & (IData)(vlSelf->__PVT__div_unit__DOT__a_neg)) 
                                             | ((IData)(vlSelf->__PVT__div_unit__DOT__a_neg_w) 
                                                & (IData)(vlSelf->__PVT__div_unit__DOT__is_word_q)));
    vlSelf->__PVT__lsu_inst__DOT__st_bsel = ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_alignment_unit__DOT__wsel_temp) 
                                             & (- (IData)(
                                                          (1U 
                                                           & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                              >> 0x1dU)))));
    vlSelf->__PVT__lsu_inst__DOT__fwd_bsel = (0xffU 
                                              & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp) 
                                                 | (((- (IData)(
                                                                (((0x1fffffffffffffffULL 
                                                                   & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [0U][4U])) 
                                                                       << 0x31U) 
                                                                      | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [0U][3U])) 
                                                                          << 0x11U) 
                                                                         | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [0U][2U])) 
                                                                            >> 0xfU)))) 
                                                                  == 
                                                                  (vlSelf->__PVT__mem_addr 
                                                                   >> 3U)) 
                                                                 & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                 [0U][0U]))) 
                                                     & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                         [0U][0U] 
                                                         << 0x1cU) 
                                                        | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                           [0U][0U] 
                                                           >> 4U))) 
                                                    | (((- (IData)(
                                                                   (((0x1fffffffffffffffULL 
                                                                      & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [1U][4U])) 
                                                                          << 0x31U) 
                                                                         | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [1U][3U])) 
                                                                             << 0x11U) 
                                                                            | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [1U][2U])) 
                                                                               >> 0xfU)))) 
                                                                     == 
                                                                     (vlSelf->__PVT__mem_addr 
                                                                      >> 3U)) 
                                                                    & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                    [1U][0U]))) 
                                                        & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                            [1U][0U] 
                                                            << 0x1cU) 
                                                           | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                              [1U][0U] 
                                                              >> 4U))) 
                                                       | (((- (IData)(
                                                                      (((0x1fffffffffffffffULL 
                                                                         & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [2U][4U])) 
                                                                             << 0x31U) 
                                                                            | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [2U][3U])) 
                                                                                << 0x11U) 
                                                                               | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [2U][2U])) 
                                                                                >> 0xfU)))) 
                                                                        == 
                                                                        (vlSelf->__PVT__mem_addr 
                                                                         >> 3U)) 
                                                                       & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                       [2U][0U]))) 
                                                           & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                               [2U][0U] 
                                                               << 0x1cU) 
                                                              | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                 [2U][0U] 
                                                                 >> 4U))) 
                                                          | (((- (IData)(
                                                                         (((0x1fffffffffffffffULL 
                                                                            & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [3U][4U])) 
                                                                                << 0x31U) 
                                                                               | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [3U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [3U][2U])) 
                                                                                >> 0xfU)))) 
                                                                           == 
                                                                           (vlSelf->__PVT__mem_addr 
                                                                            >> 3U)) 
                                                                          & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                          [3U][0U]))) 
                                                              & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                  [3U][0U] 
                                                                  << 0x1cU) 
                                                                 | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                    [3U][0U] 
                                                                    >> 4U))) 
                                                             | (((- (IData)(
                                                                            (((0x1fffffffffffffffULL 
                                                                               & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [4U][4U])) 
                                                                                << 0x31U) 
                                                                                | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [4U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [4U][2U])) 
                                                                                >> 0xfU)))) 
                                                                              == 
                                                                              (vlSelf->__PVT__mem_addr 
                                                                               >> 3U)) 
                                                                             & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                             [4U][0U]))) 
                                                                 & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                     [4U][0U] 
                                                                     << 0x1cU) 
                                                                    | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                       [4U][0U] 
                                                                       >> 4U))) 
                                                                | (((- (IData)(
                                                                               (((0x1fffffffffffffffULL 
                                                                                & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [5U][4U])) 
                                                                                << 0x31U) 
                                                                                | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [5U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [5U][2U])) 
                                                                                >> 0xfU)))) 
                                                                                == 
                                                                                (vlSelf->__PVT__mem_addr 
                                                                                >> 3U)) 
                                                                                & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [5U][0U]))) 
                                                                    & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                        [5U][0U] 
                                                                        << 0x1cU) 
                                                                       | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                          [5U][0U] 
                                                                          >> 4U))) 
                                                                   | (((- (IData)(
                                                                                (((0x1fffffffffffffffULL 
                                                                                & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [6U][4U])) 
                                                                                << 0x31U) 
                                                                                | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [6U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [6U][2U])) 
                                                                                >> 0xfU)))) 
                                                                                == 
                                                                                (vlSelf->__PVT__mem_addr 
                                                                                >> 3U)) 
                                                                                & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [6U][0U]))) 
                                                                       & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                           [6U][0U] 
                                                                           << 0x1cU) 
                                                                          | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                             [6U][0U] 
                                                                             >> 4U))) 
                                                                      | ((- (IData)(
                                                                                (((0x1fffffffffffffffULL 
                                                                                & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [7U][4U])) 
                                                                                << 0x31U) 
                                                                                | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [7U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [7U][2U])) 
                                                                                >> 0xfU)))) 
                                                                                == 
                                                                                (vlSelf->__PVT__mem_addr 
                                                                                >> 3U)) 
                                                                                & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [7U][0U]))) 
                                                                         & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                             [7U][0U] 
                                                                             << 0x1cU) 
                                                                            | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                               [7U][0U] 
                                                                               >> 4U))))))))))));
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(1U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(2U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(3U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(4U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(5U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(6U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(7U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(1U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(2U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(3U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(4U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(5U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(6U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(7U)))];
    vlSelf->__PVT__hptw__DOT__PBMTOrDAUFaultM = ((IData)(vlSelf->__PVT__hptw__DOT__ValidNonLeafPTE) 
                                                 & (IData)(
                                                           (0ULL 
                                                            != 
                                                            (0x60000000000000d0ULL 
                                                             & vlSelf->__PVT__PTE))));
    vlSelf->__PVT__lsu_inst__DOT__st_fwd_hit = ((0U 
                                                 != (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__count)) 
                                                & (((IData)(vlSelf->__PVT__lsu_inst__DOT__head_ld_bsel) 
                                                    & (IData)(vlSelf->__PVT__lsu_inst__DOT__st_fwd_bsel_o)) 
                                                   == (IData)(vlSelf->__PVT__lsu_inst__DOT__head_ld_bsel)));
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSelf->__PVT__PMPCFG_ARRAY_REGW[__Vilp] = 
            vlSelf->__Vcellout__csr_file_inst__PMPCFG_ARRAY_REGW
            [__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[1U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [1U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[2U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [2U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[3U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [3U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[4U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [4U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[5U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [5U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[6U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [6U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[7U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [7U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[8U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [8U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[9U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [9U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0xaU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0xaU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0xbU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0xbU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0xcU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0xcU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0xdU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0xdU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0xeU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0xeU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0xfU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0xfU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x10U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x10U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x11U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x11U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x12U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x12U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x13U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x13U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x14U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x14U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x15U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x15U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x16U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x16U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x17U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x17U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x18U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x18U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x19U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x19U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x1aU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x1aU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x1bU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x1bU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x1cU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x1cU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x1dU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x1dU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x1eU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x1eU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x1fU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x1fU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x20U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x20U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x21U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x21U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x22U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x22U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x23U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x23U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x24U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x24U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x25U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x25U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x26U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x26U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x27U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x27U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x28U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x28U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x29U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x29U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x2aU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x2aU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x2bU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x2bU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x2cU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x2cU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x2dU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x2dU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x2eU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x2eU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x2fU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x2fU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x30U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x30U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x31U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x31U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x32U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x32U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x33U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x33U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x34U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x34U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x35U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x35U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x36U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x36U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x37U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x37U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x38U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x38U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x39U] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x39U]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x3aU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x3aU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x3bU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x3bU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x3cU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x3cU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x3dU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x3dU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x3eU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x3eU]);
    vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW[0x3fU] 
        = (0x3fffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
           [0x3fU]);
    __Vtemp_90[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__div_remainder);
    __Vtemp_90[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__div_remainder 
                              >> 0x20U));
    __Vtemp_90[2U] = 0U;
    VL_NEGATE_W(3, __Vtemp_91, __Vtemp_90);
    __Vtemp_95[0U] = (IData)(vlSelf->__PVT__div_unit__DOT__rs1_q);
    __Vtemp_95[1U] = (IData)((vlSelf->__PVT__div_unit__DOT__rs1_q 
                              >> 0x20U));
    __Vtemp_95[2U] = 0U;
    VL_NEGATE_W(3, __Vtemp_96, __Vtemp_95);
    if (div_unit__DOT____VdfgTmp_hc2ba8d26__0) {
        vlSelf->__PVT__div_unit__DOT__reminder_tmp[0U] 
            = __Vtemp_91[0U];
        vlSelf->__PVT__div_unit__DOT__reminder_tmp[1U] 
            = __Vtemp_91[1U];
        vlSelf->__PVT__div_unit__DOT__reminder_tmp[2U] 
            = (1U & __Vtemp_91[2U]);
        vlSelf->__PVT__div_unit__DOT__a_abs_tmp[0U] 
            = __Vtemp_96[0U];
        vlSelf->__PVT__div_unit__DOT__a_abs_tmp[1U] 
            = __Vtemp_96[1U];
        vlSelf->__PVT__div_unit__DOT__a_abs_tmp[2U] 
            = (1U & __Vtemp_96[2U]);
    } else {
        vlSelf->__PVT__div_unit__DOT__reminder_tmp[0U] 
            = (IData)(vlSelf->__PVT__div_unit__DOT__div_remainder);
        vlSelf->__PVT__div_unit__DOT__reminder_tmp[1U] 
            = (IData)((vlSelf->__PVT__div_unit__DOT__div_remainder 
                       >> 0x20U));
        vlSelf->__PVT__div_unit__DOT__reminder_tmp[2U] = 0U;
        vlSelf->__PVT__div_unit__DOT__a_abs_tmp[0U] 
            = (IData)(vlSelf->__PVT__div_unit__DOT__rs1_q);
        vlSelf->__PVT__div_unit__DOT__a_abs_tmp[1U] 
            = (IData)((vlSelf->__PVT__div_unit__DOT__rs1_q 
                       >> 0x20U));
        vlSelf->__PVT__div_unit__DOT__a_abs_tmp[2U] = 0U;
    }
    if (vlSelf->__PVT__div_unit__DOT__is_word_q) {
        vlSelf->__PVT__div_unit__DOT__b_abs = (QData)((IData)(
                                                              vlSelf->__PVT__div_unit__DOT__b_abs_tmp[0U]));
        vlSelf->__PVT__div_unit__DOT__a_abs = (QData)((IData)(
                                                              vlSelf->__PVT__div_unit__DOT__a_abs_tmp[0U]));
    } else {
        vlSelf->__PVT__div_unit__DOT__b_abs = (((QData)((IData)(
                                                                vlSelf->__PVT__div_unit__DOT__b_abs_tmp[1U])) 
                                                << 0x20U) 
                                               | (QData)((IData)(
                                                                 vlSelf->__PVT__div_unit__DOT__b_abs_tmp[0U])));
        vlSelf->__PVT__div_unit__DOT__a_abs = (((QData)((IData)(
                                                                vlSelf->__PVT__div_unit__DOT__a_abs_tmp[1U])) 
                                                << 0x20U) 
                                               | (QData)((IData)(
                                                                 vlSelf->__PVT__div_unit__DOT__a_abs_tmp[0U])));
    }
    vlSelf->__PVT__lsu_inst__DOT__st_fwd_data = (((QData)((IData)(
                                                                  (0xffU 
                                                                   & ((0x80U 
                                                                       & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                       ? 
                                                                      (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                        & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                           >> 0xbU))
                                                                        ? 
                                                                       ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[2U] 
                                                                         << 0x1cU) 
                                                                        | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[2U] 
                                                                           >> 4U))
                                                                        : 
                                                                       (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                         & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                            >> 0xbU))
                                                                         ? 
                                                                        ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[2U] 
                                                                          << 0x1cU) 
                                                                         | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[2U] 
                                                                            >> 4U))
                                                                         : 
                                                                        (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                          & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                             >> 0xbU))
                                                                          ? 
                                                                         ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[2U] 
                                                                           << 0x1cU) 
                                                                          | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[2U] 
                                                                             >> 4U))
                                                                          : 
                                                                         (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                           & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                              >> 0xbU))
                                                                           ? 
                                                                          ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[2U] 
                                                                            << 0x1cU) 
                                                                           | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[2U] 
                                                                              >> 4U))
                                                                           : 
                                                                          (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                            & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                               >> 0xbU))
                                                                            ? 
                                                                           ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[2U] 
                                                                             << 0x1cU) 
                                                                            | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[2U] 
                                                                               >> 4U))
                                                                            : 
                                                                           (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                             & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0xbU))
                                                                             ? 
                                                                            ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[2U] 
                                                                              << 0x1cU) 
                                                                             | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[2U] 
                                                                                >> 4U))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0xbU))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[2U] 
                                                                               << 0x1cU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[2U] 
                                                                                >> 4U))
                                                                              : 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[2U] 
                                                                               << 0x1cU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[2U] 
                                                                                >> 4U)))))))))
                                                                       : 
                                                                      (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                        & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                           >> 0xbU))
                                                                        ? 
                                                                       ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[2U] 
                                                                         << 0x1cU) 
                                                                        | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[2U] 
                                                                           >> 4U))
                                                                        : 
                                                                       (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                         & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                            >> 0xbU))
                                                                         ? 
                                                                        ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[2U] 
                                                                          << 0x1cU) 
                                                                         | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[2U] 
                                                                            >> 4U))
                                                                         : 
                                                                        (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                          & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                             >> 0xbU))
                                                                          ? 
                                                                         ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[2U] 
                                                                           << 0x1cU) 
                                                                          | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[2U] 
                                                                             >> 4U))
                                                                          : 
                                                                         (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                           & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                              >> 0xbU))
                                                                           ? 
                                                                          ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[2U] 
                                                                            << 0x1cU) 
                                                                           | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[2U] 
                                                                              >> 4U))
                                                                           : 
                                                                          (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                            & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                               >> 0xbU))
                                                                            ? 
                                                                           ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[2U] 
                                                                             << 0x1cU) 
                                                                            | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[2U] 
                                                                               >> 4U))
                                                                            : 
                                                                           (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                             & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0xbU))
                                                                             ? 
                                                                            ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[2U] 
                                                                              << 0x1cU) 
                                                                             | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[2U] 
                                                                                >> 4U))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0xbU))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[2U] 
                                                                               << 0x1cU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[2U] 
                                                                                >> 4U))
                                                                              : 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[2U] 
                                                                               << 0x1cU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[2U] 
                                                                                >> 4U))))))))))))) 
                                                  << 0x38U) 
                                                 | (((QData)((IData)(
                                                                     (0xffU 
                                                                      & ((0x40U 
                                                                          & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                          ? 
                                                                         (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                           & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                              >> 0xaU))
                                                                           ? 
                                                                          ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[2U] 
                                                                            << 4U) 
                                                                           | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                              >> 0x1cU))
                                                                           : 
                                                                          (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                            & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                               >> 0xaU))
                                                                            ? 
                                                                           ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[2U] 
                                                                             << 4U) 
                                                                            | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                               >> 0x1cU))
                                                                            : 
                                                                           (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                             & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 0xaU))
                                                                             ? 
                                                                            ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[2U] 
                                                                              << 4U) 
                                                                             | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                >> 0x1cU))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 0xaU))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[2U] 
                                                                               << 4U) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                >> 0x1cU))
                                                                              : 
                                                                             (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                               & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 0xaU))
                                                                               ? 
                                                                              ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[2U] 
                                                                                << 4U) 
                                                                               | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                >> 0x1cU))
                                                                               : 
                                                                              (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0xaU))
                                                                                ? 
                                                                               ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                >> 0x1cU))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0xaU))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                >> 0x1cU)))))))))
                                                                          : 
                                                                         (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                           & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                              >> 0xaU))
                                                                           ? 
                                                                          ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[2U] 
                                                                            << 4U) 
                                                                           | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                              >> 0x1cU))
                                                                           : 
                                                                          (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                            & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                               >> 0xaU))
                                                                            ? 
                                                                           ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[2U] 
                                                                             << 4U) 
                                                                            | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                               >> 0x1cU))
                                                                            : 
                                                                           (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                             & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 0xaU))
                                                                             ? 
                                                                            ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[2U] 
                                                                              << 4U) 
                                                                             | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                >> 0x1cU))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 0xaU))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[2U] 
                                                                               << 4U) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                >> 0x1cU))
                                                                              : 
                                                                             (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                               & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 0xaU))
                                                                               ? 
                                                                              ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[2U] 
                                                                                << 4U) 
                                                                               | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                >> 0x1cU))
                                                                               : 
                                                                              (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0xaU))
                                                                                ? 
                                                                               ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                >> 0x1cU))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0xaU))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                >> 0x1cU))))))))))))) 
                                                     << 0x30U) 
                                                    | (((QData)((IData)(
                                                                        (0xffU 
                                                                         & ((0x20U 
                                                                             & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                             ? 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 9U))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                               << 0xcU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                >> 0x14U))
                                                                              : 
                                                                             (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                               & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 9U))
                                                                               ? 
                                                                              ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                << 0xcU) 
                                                                               | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                >> 0x14U))
                                                                               : 
                                                                              (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 9U))
                                                                                ? 
                                                                               ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                >> 0x14U))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                >> 0x14U)))))))))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 9U))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                               << 0xcU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                >> 0x14U))
                                                                              : 
                                                                             (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                               & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 9U))
                                                                               ? 
                                                                              ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                << 0xcU) 
                                                                               | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                >> 0x14U))
                                                                               : 
                                                                              (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 9U))
                                                                                ? 
                                                                               ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                >> 0x14U))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                >> 0x14U))))))))))))) 
                                                        << 0x28U) 
                                                       | (((QData)((IData)(
                                                                           (0xffU 
                                                                            & ((0x10U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                ? 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                >> 0xcU)))))))))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                >> 0xcU))))))))))))) 
                                                           << 0x20U) 
                                                          | (QData)((IData)(
                                                                            ((((8U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                ? 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                >> 4U)))))))))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                >> 4U)))))))))) 
                                                                              << 0x18U) 
                                                                             | ((0xff0000U 
                                                                                & (((4U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                 ? 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                >> 0x1cU)))))))))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                >> 0x1cU)))))))))) 
                                                                                << 0x10U)) 
                                                                                | ((0xff00U 
                                                                                & (((2U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                 ? 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                >> 0x14U)))))))))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                >> 0x14U)))))))))) 
                                                                                << 8U)) 
                                                                                | (0xffU 
                                                                                & ((1U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                 ? 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                >> 0xcU)))))))))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                >> 0xcU))))))))))))))))))));
    vlSelf->hptw__DOT____VdfgTmp_ha8693ddc__0 = ((IData)(vlSelf->__PVT__hptw__DOT__PBMTOrDAUFaultM) 
                                                 & (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk));
    lsu_inst__DOT____VdfgTmp_h94eab745__0 = ((IData)(vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__load_in_progress) 
                                             | (IData)(vlSelf->__PVT__lsu_inst__DOT__st_fwd_hit));
    vlSelf->__PVT__lsu_inst__DOT__sel_st_o = (((0U 
                                                != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_count)) 
                                               & (~ (IData)(vlSelf->__PVT__lsu_inst__DOT__st_fwd_hit))) 
                                              & (~ (IData)(vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__load_in_progress)));
    vlSelf->__PVT__lsu_inst__DOT__sel_ld_o = (((0U 
                                                != (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__count)) 
                                               & (~ (IData)(vlSelf->__PVT__lsu_inst__DOT__st_fwd_hit))) 
                                              & (~ (IData)(vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__store_in_progress)));
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSelf->__Vcellinp__immu__PMPCFG_ARRAY_REGW[__Vilp] 
            = vlSelf->__PVT__PMPCFG_ARRAY_REGW[__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSelf->__Vcellinp__dmmu__PMPCFG_ARRAY_REGW[__Vilp] 
            = vlSelf->__PVT__PMPCFG_ARRAY_REGW[__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSelf->__PVT__PMPADDR_ARRAY_REGW[__Vilp] = 
            vlSelf->__Vcellout__csr_file_inst__PMPADDR_ARRAY_REGW
            [__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    if (lsu_inst__DOT____VdfgTmp_h94eab745__0) {
        vlSelf->__PVT__st_comm_rob_id_o = (0x3fU & (IData)(vlSelf->__PVT__lsu_inst__DOT__ld_rob_id_o));
        vlSelf->__PVT__lsu_rob_id_mem = (0x3fU & (IData)(vlSelf->__PVT__lsu_inst__DOT__ld_rob_id_o));
    } else {
        vlSelf->__PVT__st_comm_rob_id_o = (0x3fU & 
                                           ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                             [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][4U] 
                                             << 0x14U) 
                                            | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                               [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][4U] 
                                               >> 0xcU)));
        vlSelf->__PVT__lsu_rob_id_mem = (0x3fU & ((
                                                   vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                   [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_head_ptr][4U] 
                                                   << 0x14U) 
                                                  | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                     [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_head_ptr][4U] 
                                                     >> 0xcU)));
    }
    if (vlSelf->__PVT__lsu_inst__DOT__sel_ld_o) {
        vlSelf->__PVT__atomic_unit_wdata_intermediate = 0ULL;
        vlSelf->__PVT__mem_op_mem = (7U & (IData)(vlSelf->__PVT__lsu_inst__DOT__ld_funct3_o));
        vlSelf->__PVT__mem_addr_mem_virt = vlSelf->__PVT__lsu_inst__DOT__ld_addr_o;
        vlSelf->__PVT__core_mem_read = 1U;
    } else {
        if (vlSelf->__PVT__lsu_inst__DOT__sel_st_o) {
            vlSelf->__PVT__atomic_unit_wdata_intermediate 
                = (((QData)((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                    [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][2U])) 
                    << 0x34U) | (((QData)((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                  [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][1U])) 
                                  << 0x14U) | ((QData)((IData)(
                                                               vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                               [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][0U])) 
                                               >> 0xcU)));
            vlSelf->__PVT__mem_op_mem = (7U & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][0U] 
                                                << 0x1fU) 
                                               | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                  [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][0U] 
                                                  >> 1U)));
            vlSelf->__PVT__mem_addr_mem_virt = (((QData)((IData)(
                                                                 vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                 [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][4U])) 
                                                 << 0x34U) 
                                                | (((QData)((IData)(
                                                                    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                    [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][3U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                      [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][2U])) 
                                                      >> 0xcU)));
        } else {
            vlSelf->__PVT__atomic_unit_wdata_intermediate = 0ULL;
            vlSelf->__PVT__mem_op_mem = (7U & 0U);
            vlSelf->__PVT__mem_addr_mem_virt = 0ULL;
        }
        vlSelf->__PVT__core_mem_read = 0U;
    }
    vlSelf->__PVT__core_mem_write = ((1U & (~ (IData)(vlSelf->__PVT__lsu_inst__DOT__sel_ld_o))) 
                                     && (IData)(vlSelf->__PVT__lsu_inst__DOT__sel_st_o));
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__PMPCFG_ARRAY_REGW[__Vilp] 
            = vlSelf->__Vcellinp__immu__PMPCFG_ARRAY_REGW
            [__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__pmp__DOT__pmpchecker.__PVT__PMPCFG_ARRAY_REGW[__Vilp] 
            = vlSelf->__Vcellinp__dmmu__PMPCFG_ARRAY_REGW
            [__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSelf->__Vcellinp__immu__PMPADDR_ARRAY_REGW[__Vilp] 
            = vlSelf->__PVT__PMPADDR_ARRAY_REGW[__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSelf->__Vcellinp__dmmu__PMPADDR_ARRAY_REGW[__Vilp] 
            = vlSelf->__PVT__PMPADDR_ARRAY_REGW[__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    vlSelf->__PVT__div_unit__DOT__u_divu__DOT__lzc_a = 0U;
    vlSelf->__PVT__div_unit__DOT__u_divu__DOT__unnamedblk1__DOT__bit_no = 0x3fU;
    {
        while (VL_LTES_III(32, 0U, vlSelf->__PVT__div_unit__DOT__u_divu__DOT__unnamedblk1__DOT__bit_no)) {
            if ((1U & (IData)((vlSelf->__PVT__div_unit__DOT__a_abs 
                               >> (0x3fU & vlSelf->__PVT__div_unit__DOT__u_divu__DOT__unnamedblk1__DOT__bit_no))))) {
                goto __Vlabel1;
            }
            vlSelf->__PVT__div_unit__DOT__u_divu__DOT__lzc_a 
                = (0x7fU & ((IData)(1U) + (IData)(vlSelf->__PVT__div_unit__DOT__u_divu__DOT__lzc_a)));
            vlSelf->__PVT__div_unit__DOT__u_divu__DOT__unnamedblk1__DOT__bit_no 
                = (vlSelf->__PVT__div_unit__DOT__u_divu__DOT__unnamedblk1__DOT__bit_no 
                   - (IData)(1U));
        }
        __Vlabel1: ;
    }
    if ((((0U < (IData)(vlSelf->__PVT__rob_inst__DOT__num_entries)) 
          & (vlSelf->__PVT__rob_inst__DOT__rob_entries
             [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
             >> 0x1dU)) & ((vlSelf->__PVT__rob_inst__DOT__rob_entries
                            [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                            >> 0x1cU) | (((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                           [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                           >> 0xbU) 
                                          & ((IData)(vlSelf->__PVT__lsu_rob_id_mem) 
                                             == (IData)(vlSelf->__PVT__rob_inst__DOT__head))) 
                                         & (0U != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)))))) {
        vlSelf->__Vcellout__rob_inst__commit_exception_pc 
            = (((QData)((IData)(vlSelf->__PVT__rob_inst__DOT__rob_entries
                                [vlSelf->__PVT__rob_inst__DOT__head][9U])) 
                << 0x2aU) | (((QData)((IData)(vlSelf->__PVT__rob_inst__DOT__rob_entries
                                              [vlSelf->__PVT__rob_inst__DOT__head][8U])) 
                              << 0xaU) | ((QData)((IData)(
                                                          vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                          [vlSelf->__PVT__rob_inst__DOT__head][7U])) 
                                          >> 0x16U)));
        vlSelf->__PVT__commit_pc = (((QData)((IData)(
                                                     vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                     [vlSelf->__PVT__rob_inst__DOT__head][9U])) 
                                     << 0x2aU) | (((QData)((IData)(
                                                                   vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                                   [vlSelf->__PVT__rob_inst__DOT__head][8U])) 
                                                   << 0xaU) 
                                                  | ((QData)((IData)(
                                                                     vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                                     [vlSelf->__PVT__rob_inst__DOT__head][7U])) 
                                                     >> 0x16U)));
        vlSelf->__PVT__commit_rdata2 = (((QData)((IData)(
                                                         vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                         [vlSelf->__PVT__rob_inst__DOT__head][2U])) 
                                         << 0x36U) 
                                        | (((QData)((IData)(
                                                            vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                            [vlSelf->__PVT__rob_inst__DOT__head][1U])) 
                                            << 0x16U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                              [vlSelf->__PVT__rob_inst__DOT__head][0U])) 
                                              >> 0xaU)));
        vlSelf->__PVT__commit_rdata1 = (((QData)((IData)(
                                                         vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                         [vlSelf->__PVT__rob_inst__DOT__head][4U])) 
                                         << 0x36U) 
                                        | (((QData)((IData)(
                                                            vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                            [vlSelf->__PVT__rob_inst__DOT__head][3U])) 
                                            << 0x16U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                              [vlSelf->__PVT__rob_inst__DOT__head][2U])) 
                                              >> 0xaU)));
        vlSelf->__PVT__commit_inst = ((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                       [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                       << 0x16U) | 
                                      (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                       [vlSelf->__PVT__rob_inst__DOT__head][4U] 
                                       >> 0xaU));
        vlSelf->__PVT__commit_data = (((QData)((IData)(
                                                       vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                       [vlSelf->__PVT__rob_inst__DOT__head][0xbU])) 
                                       << 0x2aU) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                        [vlSelf->__PVT__rob_inst__DOT__head][0xaU])) 
                                        << 0xaU) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                        [vlSelf->__PVT__rob_inst__DOT__head][9U])) 
                                        >> 0x16U)));
        vlSelf->__PVT__commit_rd = (0x1fU & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                             [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                             >> 0x16U));
        vlSelf->__PVT__commit_exception_code = (0x3fU 
                                                & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                   [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                                   >> 0xcU));
    } else {
        vlSelf->__Vcellout__rob_inst__commit_exception_pc = 0ULL;
        vlSelf->__PVT__commit_pc = 0ULL;
        vlSelf->__PVT__commit_rdata2 = 0ULL;
        vlSelf->__PVT__commit_rdata1 = 0ULL;
        vlSelf->__PVT__commit_inst = 0U;
        vlSelf->__PVT__commit_data = 0ULL;
        vlSelf->__PVT__commit_rd = 0U;
        vlSelf->__PVT__commit_exception_code = 0U;
    }
    vlSelf->__PVT__commit_reg = ((((0U < (IData)(vlSelf->__PVT__rob_inst__DOT__num_entries)) 
                                   & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                      [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                      >> 0x1dU)) & 
                                  ((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                    [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                    >> 0x1cU) | (((
                                                   vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                   [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                                   >> 0xbU) 
                                                  & ((IData)(vlSelf->__PVT__lsu_rob_id_mem) 
                                                     == (IData)(vlSelf->__PVT__rob_inst__DOT__head))) 
                                                 & (0U 
                                                    != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count))))) 
                                 && (1U & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                           [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                           >> 0xaU)));
    vlSelf->__PVT__commit_store = ((((0U < (IData)(vlSelf->__PVT__rob_inst__DOT__num_entries)) 
                                     & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                        [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                        >> 0x1dU)) 
                                    & ((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                        [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                        >> 0x1cU) | 
                                       (((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                          [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                          >> 0xbU) 
                                         & ((IData)(vlSelf->__PVT__lsu_rob_id_mem) 
                                            == (IData)(vlSelf->__PVT__rob_inst__DOT__head))) 
                                        & (0U != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count))))) 
                                   && (((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                         [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                         >> 0xbU) & 
                                        ((IData)(vlSelf->__PVT__lsu_rob_id_mem) 
                                         == (IData)(vlSelf->__PVT__rob_inst__DOT__head))) 
                                       & (0U != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count))));
    vlSelf->__PVT__commit_trap_mret = ((((0U < (IData)(vlSelf->__PVT__rob_inst__DOT__num_entries)) 
                                         & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                            [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                            >> 0x1dU)) 
                                        & ((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                            [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                            >> 0x1cU) 
                                           | (((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                                >> 0xbU) 
                                               & ((IData)(vlSelf->__PVT__lsu_rob_id_mem) 
                                                  == (IData)(vlSelf->__PVT__rob_inst__DOT__head))) 
                                              & (0U 
                                                 != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count))))) 
                                       && (1U & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                 [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                                 >> 0x13U)));
    vlSelf->__PVT__commit_trap_sret = ((((0U < (IData)(vlSelf->__PVT__rob_inst__DOT__num_entries)) 
                                         & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                            [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                            >> 0x1dU)) 
                                        & ((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                            [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                            >> 0x1cU) 
                                           | (((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                                >> 0xbU) 
                                               & ((IData)(vlSelf->__PVT__lsu_rob_id_mem) 
                                                  == (IData)(vlSelf->__PVT__rob_inst__DOT__head))) 
                                              & (0U 
                                                 != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count))))) 
                                       && (1U & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                 [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                                 >> 0x12U)));
    vlSelf->__PVT__commit_exception = ((((0U < (IData)(vlSelf->__PVT__rob_inst__DOT__num_entries)) 
                                         & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                            [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                            >> 0x1dU)) 
                                        & ((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                            [vlSelf->__PVT__rob_inst__DOT__head][0xbU] 
                                            >> 0x1cU) 
                                           | (((vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                                >> 0xbU) 
                                               & ((IData)(vlSelf->__PVT__lsu_rob_id_mem) 
                                                  == (IData)(vlSelf->__PVT__rob_inst__DOT__head))) 
                                              & (0U 
                                                 != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count))))) 
                                       && (1U & (vlSelf->__PVT__rob_inst__DOT__rob_entries
                                                 [vlSelf->__PVT__rob_inst__DOT__head][5U] 
                                                 >> 0x14U)));
    if ((9U != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))) {
        vlSelf->__PVT__mem_wdata_mem = vlSelf->__PVT__PTE;
        vlSelf->hptw__DOT____Vcellinp__vadrmux____pinNumber2 
            = vlSelf->__PVT__hptw_vaddr_stable;
        vlSelf->__PVT__hptw_muxed_rw = (((IData)(vlSelf->hptw__DOT____VdfgTmp_hccdf6906__0) 
                                         << 1U) | (0xaU 
                                                   == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)));
    } else {
        vlSelf->__PVT__mem_wdata_mem = vlSelf->__PVT__atomic_unit_wdata_intermediate;
        vlSelf->hptw__DOT____Vcellinp__vadrmux____pinNumber2 
            = vlSelf->__PVT__mem_addr_mem_virt;
        vlSelf->__PVT__hptw_muxed_rw = (((IData)(vlSelf->__PVT__core_mem_read) 
                                         << 1U) | (IData)(vlSelf->__PVT__core_mem_write));
    }
    vlSelf->hptw__DOT____VdfgTmp_h99cc5571__0 = ((~ (IData)(vlSelf->__PVT__core_mem_write)) 
                                                 & (IData)(vlSelf->__PVT__core_mem_read));
    vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__SetDirty 
        = ((~ (IData)((vlSelf->__PVT__PTE >> 7U))) 
           & ((IData)(vlSelf->__PVT__core_mem_write) 
              & (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)));
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__PMPADDR_ARRAY_REGW[__Vilp] 
            = vlSelf->__Vcellinp__immu__PMPADDR_ARRAY_REGW
            [__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    __Vilp = 0U;
    while ((__Vilp <= 0x3fU)) {
        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__pmp__DOT__pmpchecker.__PVT__PMPADDR_ARRAY_REGW[__Vilp] 
            = vlSelf->__Vcellinp__dmmu__PMPADDR_ARRAY_REGW
            [__Vilp];
        __Vilp = ((IData)(1U) + __Vilp);
    }
    vlSelf->__PVT__rob_inst__DOT__commit = ((0U < (IData)(vlSelf->__PVT__rob_inst__DOT__num_entries)) 
                                            & ((rob_inst__DOT____VdfgTmp_hafbd6103__0[0xbU] 
                                                >> 0x1dU) 
                                               & ((~ 
                                                   ((IData)(vlSelf->__PVT__commit_store) 
                                                    & (8U 
                                                       == (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_count)))) 
                                                  & ((rob_inst__DOT____VdfgTmp_hafbd6103__0[0xbU] 
                                                      >> 0x1cU) 
                                                     | ((rob_inst__DOT____VdfgTmp_hafbd6103__0[5U] 
                                                         >> 0xbU) 
                                                        & ((0U 
                                                            != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                                                           & ((IData)(vlSelf->__PVT__rob_inst__DOT__head) 
                                                              == (IData)(vlSelf->__PVT__lsu_rob_id_mem))))))));
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__do_commit_move 
        = ((IData)(vlSelf->__PVT__commit_store) & (
                                                   (8U 
                                                    != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_count)) 
                                                   & ((0U 
                                                       != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                                                      | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                         >> 0x1dU))));
    vlSelf->__PVT__rvfi_valid = ((~ ((IData)(vlSelf->__PVT__commit_trap_mret) 
                                     | (IData)(vlSelf->__PVT__commit_trap_sret))) 
                                 & (IData)(vlSelf->__PVT__commit_reg));
    vlSelf->__PVT__trap_cause = ((IData)(vlSelf->__PVT__commit_exception)
                                  ? (IData)(vlSelf->__PVT__commit_exception_code)
                                  : ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_S)
                                      ? 9U : ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_S)
                                               ? 5U
                                               : ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_S)
                                                   ? 1U
                                                   : 
                                                  ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_M)
                                                    ? 9U
                                                    : 
                                                   ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_M)
                                                     ? 5U
                                                     : 
                                                    ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_M)
                                                      ? 1U
                                                      : 
                                                     ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_ext_M)
                                                       ? 0xbU
                                                       : 
                                                      ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_timer_M)
                                                        ? 7U
                                                        : 
                                                       ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_soft_M)
                                                         ? 3U
                                                         : 0U))))))))));
    vlSelf->__PVT__csr_file_inst__DOT__trap_to_s_mode 
        = (((IData)(vlSelf->__PVT__commit_exception) 
            & ((3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
               & (IData)((vlSelf->__PVT__csr_file_inst__DOT__medeleg_reg 
                          >> (0x1fU & (IData)(vlSelf->__PVT__commit_exception_code)))))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_S) 
              | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_S) 
                 | (IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_S))));
    vlSelf->__PVT__dmmu__DOT__ReadNoAmoAccessM = (IData)(
                                                         (2U 
                                                          == (IData)(vlSelf->__PVT__hptw_muxed_rw)));
    vlSelf->__PVT__hptw_req_active = (IData)((0U != (IData)(vlSelf->__PVT__hptw_muxed_rw)));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess 
        = (IData)((0U != (IData)(vlSelf->__PVT__hptw_muxed_rw)));
    vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__AccessedPTE 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__PTE) 
           | (QData)((IData)((0x40U | ((0x80U & (((IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__SetDirty) 
                                                  | (IData)(
                                                            (vlSelf->__PVT__PTE 
                                                             >> 7U))) 
                                                 << 7U)) 
                                       | (0x3fU & (IData)(vlSelf->__PVT__PTE)))))));
    vlSelf->__PVT__hptw__DOT__HPTWUpdateDA = ((((~ (IData)(
                                                           (4ULL 
                                                            == 
                                                            (6ULL 
                                                             & vlSelf->__PVT__PTE)))) 
                                                & (IData)(vlSelf->__PVT__PTE)) 
                                               & (IData)(vlSelf->__PVT__hptw__DOT__LeafPTE)) 
                                              & (((~ (IData)(
                                                             (vlSelf->__PVT__PTE 
                                                              >> 6U))) 
                                                  | (IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__SetDirty)) 
                                                 & ((~ 
                                                     ((((~ (IData)(
                                                                   (vlSelf->__PVT__PTE 
                                                                    >> 4U))) 
                                                        & (0U 
                                                           == (IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode))) 
                                                       | ((1U 
                                                           == (IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode)) 
                                                          & ((IData)(
                                                                     (vlSelf->__PVT__PTE 
                                                                      >> 4U)) 
                                                             & ((~ (IData)(
                                                                           (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                                            >> 0x12U))) 
                                                                & (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk))))) 
                                                      | (((IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)
                                                           ? 
                                                          (((IData)(vlSelf->__PVT__core_mem_read) 
                                                            & ((~ (IData)(
                                                                          (vlSelf->__PVT__PTE 
                                                                           >> 1U))) 
                                                               & ((~ (IData)(
                                                                             (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                                              >> 0x13U))) 
                                                                  | (~ (IData)(
                                                                               (vlSelf->__PVT__PTE 
                                                                                >> 3U)))))) 
                                                           | ((~ (IData)(
                                                                         (vlSelf->__PVT__PTE 
                                                                          >> 2U))) 
                                                              & (IData)(vlSelf->__PVT__core_mem_write)))
                                                           : 
                                                          (~ (IData)(
                                                                     (vlSelf->__PVT__PTE 
                                                                      >> 3U)))) 
                                                         | ((IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__UpperBitsUnequalD) 
                                                            | ((~ (IData)(vlSelf->__PVT__PTE)) 
                                                               | (((4U 
                                                                    == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                                   & (0U 
                                                                      != 
                                                                      (0x7ffffffU 
                                                                       & (IData)(
                                                                                (vlSelf->__PVT__PTE 
                                                                                >> 0xaU))))) 
                                                                  | (((2U 
                                                                       == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                                      & (0U 
                                                                         != 
                                                                         (0x3ffffU 
                                                                          & (IData)(
                                                                                (vlSelf->__PVT__PTE 
                                                                                >> 0xaU))))) 
                                                                     | ((0U 
                                                                         == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                                        & (0U 
                                                                           != 
                                                                           (0x1ffU 
                                                                            & (IData)(
                                                                                (vlSelf->__PVT__PTE 
                                                                                >> 0xaU)))))))))))) 
                                                    & (IData)(
                                                              (vlSelf->__PVT__csr_file_inst__DOT__menvcfg_reg 
                                                               >> 0x3dU)))));
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__do_enq 
        = ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
            >> 0x1dU) & ((8U != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                         & (~ (((0U == (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__do_commit_move)) 
                               | ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__last_enq_valid) 
                                  & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__last_enq_rob_id) 
                                     == (0x3fU & ((
                                                   vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                                   << 1U) 
                                                  | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                     >> 0x1fU)))))))));
    vlSelf->__PVT__tvec = ((IData)(vlSelf->__PVT__csr_file_inst__DOT__trap_to_s_mode)
                            ? vlSelf->__PVT__csr_file_inst__DOT__stvec_reg
                            : vlSelf->__PVT__csr_file_inst__DOT__mtvec_reg);
    vlSelf->__VdfgTmp_hee5a6bb2__0 = ((IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess) 
                                      & (5U >> (3U 
                                                & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                   >> 0x16U))));
    vlSelf->__VdfgTmp_hee684131__0 = ((IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess) 
                                      & (4U >> (3U 
                                                & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                   >> 0x16U))));
    vlSelf->__PVT__hptw__DOT__UpdatePTE = ((8U == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                           & (IData)(vlSelf->__PVT__hptw__DOT__HPTWUpdateDA));
    hptw__DOT____VdfgTmp_h5d786508__0 = ((~ (IData)(vlSelf->__PVT__hptw__DOT__HPTWUpdateDA)) 
                                         & (8U == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)));
    vlSelf->__PVT__ITLBWriteF = ((~ (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)) 
                                 & (IData)(hptw__DOT____VdfgTmp_h5d786508__0));
    vlSelf->__PVT__DTLBWriteM = ((IData)(hptw__DOT____VdfgTmp_h5d786508__0) 
                                 & (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
        = (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines 
           & (- (IData)((IData)(vlSelf->__PVT__ITLBWriteF))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
        = (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines 
           & (- (IData)((IData)(vlSelf->__PVT__DTLBWriteM))));
}

extern const VlUnpacked<CData/*4:0*/, 256> Vtb_top__ConstPool__TABLE_hce6a9c2e_0;

VL_ATTR_COLD void Vtb_top_data_path__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__1(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__1\n"); );
    // Init
    CData/*7:0*/ __Vtableidx6;
    __Vtableidx6 = 0;
    // Body
    if ((4U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
        if ((0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = ((IData)(vlSelf->__PVT__alu_op1_exe) 
                   + (IData)(vlSelf->__PVT__alu_op2_exe));
        } else if ((0x100U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = ((IData)(vlSelf->__PVT__alu_op1_exe) 
                   - (IData)(vlSelf->__PVT__alu_op2_exe));
        } else if ((1U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = ((IData)(vlSelf->__PVT__alu_op1_exe) 
                   << (0x1fU & (IData)(vlSelf->__PVT__alu_op2_exe)));
        } else if ((5U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = ((IData)(vlSelf->__PVT__alu_op1_exe) 
                   >> (0x1fU & (IData)(vlSelf->__PVT__alu_op2_exe)));
        } else if ((0x105U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = VL_SHIFTRS_III(32,32,5, (IData)(vlSelf->__PVT__alu_op1_exe), 
                                 (0x1fU & (IData)(vlSelf->__PVT__alu_op2_exe)));
        }
        vlSelf->__PVT__alu_result_exe = (((QData)((IData)(
                                                          (- (IData)(
                                                                     (vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                                                                      >> 0x1fU))))) 
                                          << 0x20U) 
                                         | (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__alu_result_w)));
    } else {
        vlSelf->__PVT__alu_result_exe = ((0x200U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                          ? 0ULL : 
                                         ((0x100U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                           ? ((0x80U 
                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                               ? ((0x40U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                   ? 0ULL
                                                   : 
                                                  ((0x20U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                    ? 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 0ULL
                                                         : (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__brev8_o)))
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(
                                                                           (((IData)(vlSelf->__PVT__alu_op1_exe) 
                                                                             << 0x18U) 
                                                                            | ((0xff0000U 
                                                                                & ((IData)(
                                                                                (vlSelf->__PVT__alu_op1_exe 
                                                                                >> 8U)) 
                                                                                << 0x10U)) 
                                                                               | ((0xff00U 
                                                                                & ((IData)(
                                                                                (vlSelf->__PVT__alu_op1_exe 
                                                                                >> 0x10U)) 
                                                                                << 8U)) 
                                                                                | (0xffU 
                                                                                & (IData)(
                                                                                (vlSelf->__PVT__alu_op1_exe 
                                                                                >> 0x18U))))))))
                                                         : 0ULL))
                                                       : 0ULL)))
                                                    : 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        ((vlSelf->__PVT__alu_op1_exe 
                                                          >> 
                                                          (0x3fU 
                                                           & (IData)(vlSelf->__PVT__alu_op2_exe))) 
                                                         | VL_SHIFTL_QQI(64,64,32, vlSelf->__PVT__alu_op1_exe, 
                                                                         ((IData)(0x40U) 
                                                                          - 
                                                                          (0x3fU 
                                                                           & (IData)(vlSelf->__PVT__alu_op2_exe)))))
                                                         : 0ULL))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        ((vlSelf->__PVT__alu_op1_exe 
                                                          << 
                                                          (0x3fU 
                                                           & (IData)(vlSelf->__PVT__alu_op2_exe))) 
                                                         | VL_SHIFTR_QQI(64,64,32, vlSelf->__PVT__alu_op1_exe, 
                                                                         ((IData)(0x40U) 
                                                                          - 
                                                                          (0x3fU 
                                                                           & (IData)(vlSelf->__PVT__alu_op2_exe)))))
                                                         : 0ULL)))))))
                                               : ((0x40U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                   ? 0ULL
                                                   : 
                                                  ((0x20U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                    ? 0ULL
                                                    : 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         & (~ vlSelf->__PVT__alu_op2_exe))
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         | (~ vlSelf->__PVT__alu_op2_exe)))
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        VL_SHIFTRS_QQI(64,64,6, vlSelf->__PVT__alu_op1_exe, 
                                                                       (0x3fU 
                                                                        & (IData)(vlSelf->__PVT__alu_op2_exe)))
                                                         : 
                                                        ((~ vlSelf->__PVT__alu_op1_exe) 
                                                         ^ vlSelf->__PVT__alu_op2_exe)))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 0ULL
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         - vlSelf->__PVT__alu_op2_exe)))))))))
                                           : ((0x80U 
                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                               ? ((0x40U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                   ? 0ULL
                                                   : 
                                                  ((0x20U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                    ? 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 0ULL
                                                         : (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__xperm8_o))))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 0ULL
                                                         : (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__xperm4_o)))
                                                        : 0ULL))))
                                                    : 0ULL))
                                               : ((0x40U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                   ? 0ULL
                                                   : 
                                                  ((0x20U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                    ? 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 0ULL
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(
                                                                           (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
                                                                            >> 0x20U)))
                                                         : 0ULL)
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product))
                                                         : 0ULL)))
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(
                                                                           ((0xff00U 
                                                                             & ((IData)(vlSelf->__PVT__alu_op2_exe) 
                                                                                << 8U)) 
                                                                            | (0xffU 
                                                                               & (IData)(vlSelf->__PVT__alu_op1_exe)))))
                                                         : 0ULL)
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__unzip_o))
                                                         : (QData)((IData)(
                                                                           (((IData)(vlSelf->__PVT__alu_op2_exe) 
                                                                             << 0x10U) 
                                                                            | (0xffffU 
                                                                               & (IData)(vlSelf->__PVT__alu_op1_exe)))))))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__zip_o))
                                                         : 0ULL)))))
                                                    : 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         & vlSelf->__PVT__alu_op2_exe)
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         | vlSelf->__PVT__alu_op2_exe))
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         >> 
                                                         (0x3fU 
                                                          & (IData)(vlSelf->__PVT__alu_op2_exe)))
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         ^ vlSelf->__PVT__alu_op2_exe)))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(
                                                                           (vlSelf->__PVT__alu_op1_exe 
                                                                            < vlSelf->__PVT__alu_op2_exe)))
                                                         : 
                                                        (VL_LTS_IQQ(64, vlSelf->__PVT__alu_op1_exe, vlSelf->__PVT__alu_op2_exe)
                                                          ? 1ULL
                                                          : 0ULL))
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         << 
                                                         (0x3fU 
                                                          & (IData)(vlSelf->__PVT__alu_op2_exe)))
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         + vlSelf->__PVT__alu_op2_exe)))))))))));
    }
    vlSelf->__VdfgTmp_h735a3b33__0 = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__r_type_id) 
                                      & ((~ (IData)(
                                                    (0U 
                                                     != 
                                                     (0x3fU 
                                                      & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                          << 3U) 
                                                         | (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                            >> 0x1dU)))))) 
                                         & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                            >> 0x1cU)));
    vlSelf->__VdfgTmp_h6828d721__0 = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__sys_inst_id) 
                                      & (0U == (0x38000U 
                                                & vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U])));
    vlSelf->__PVT__csr_inst_id = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__sys_inst_id) 
                                  & (0U != (7U & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                  >> 0xfU))));
    vlSelf->__PVT__imm_gen_inst__DOT__u_type = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__auipc_id) 
                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__lui_id));
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) {
        vlSelf->__Vcellinp__csr_file_inst__csr_cmd = 1U;
        vlSelf->__Vcellinp__csr_file_inst__csr_wdata 
            = (QData)((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellout__debug_top_inst__ar_do_o));
        vlSelf->__Vcellinp__reg_file_inst__raddr1 = 
            (0x1fU & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad));
        vlSelf->__Vcellinp__csr_file_inst__csr_addr 
            = (0xfffU & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad));
        vlSelf->__Vcellinp__csr_file_inst__csr_en = 
            (1U & ((IData)(vlSelf->__VdfgTmp_h83806094__0) 
                   & (0x1000U > (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad))));
        vlSelf->__Vcellinp__reg_file_inst__waddr = 
            (0x1fU & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad));
    } else {
        vlSelf->__Vcellinp__csr_file_inst__csr_cmd 
            = (3U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                     >> 0x16U));
        vlSelf->__Vcellinp__csr_file_inst__csr_wdata 
            = ((0x1000000U & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])
                ? (((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                    << 0x2fU) | (((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[9U])) 
                                  << 0xfU) | ((QData)((IData)(
                                                              vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                              >> 0x11U)))
                : (((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                    << 0x2fU) | (((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U])) 
                                  << 0xfU) | ((QData)((IData)(
                                                              vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                                              >> 0x11U))));
        vlSelf->__Vcellinp__reg_file_inst__raddr1 = 
            (0x1fU & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                       << 0xeU) | (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                   >> 0x12U)));
        vlSelf->__Vcellinp__csr_file_inst__csr_addr 
            = (0xfffU & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                          << 0x1bU) | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                                       >> 5U)));
        vlSelf->__Vcellinp__csr_file_inst__csr_en = 
            (1U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                   >> 0x16U));
        vlSelf->__Vcellinp__reg_file_inst__waddr = 
            (0x1fU & (IData)(vlSelf->__PVT__commit_rd));
    }
    vlSelf->__PVT__flush_rst = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__branch_hazard) 
                                | (IData)(vlSelf->__PVT__trap_ret_mem));
    vlSelf->__Vcellinp__csr_file_inst__trap_mret = 
        ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dont_trap)) 
         & (IData)(vlSelf->__PVT__commit_trap_mret));
    vlSelf->__Vcellinp__csr_file_inst__trap_sret = 
        ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dont_trap)) 
         & (IData)(vlSelf->__PVT__commit_trap_sret));
    vlSelf->__PVT__trap = ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dont_trap)) 
                           & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_S) 
                              | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_S) 
                                 | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_S) 
                                    | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_soft_M) 
                                       | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_timer_M) 
                                          | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_ext_M) 
                                             | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_M) 
                                                | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_M) 
                                                   | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_M) 
                                                      | (IData)(vlSelf->__PVT__commit_exception)))))))))));
    if (vlSelf->__PVT__imm_gen_inst__DOT__u_type) {
        if (vlSelf->__PVT__imm_gen_inst__DOT__u_type) {
            vlSelf->imm_gen_inst__DOT____Vcellout__imm_30_to_20_mux__out_ 
                = (0x7ffU & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                              << 9U) | (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                        >> 0x17U)));
        }
    } else {
        vlSelf->imm_gen_inst__DOT____Vcellout__imm_30_to_20_mux__out_ 
            = (0x7ffU & (- (IData)((1U & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                          >> 2U)))));
    }
    vlSelf->__PVT__imm_gen_inst__DOT__i_type = (1U 
                                                & (~ 
                                                   ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__jal_id) 
                                                    | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__branch_id) 
                                                       | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_write_id) 
                                                          | (IData)(vlSelf->__PVT__imm_gen_inst__DOT__u_type))))));
    vlSelf->imm_gen_inst__DOT____Vcellinp__imm_19_to_12_mux__sel 
        = ((IData)(vlSelf->__PVT__imm_gen_inst__DOT__u_type) 
           | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__jal_id));
    vlSelf->__PVT__csr_file_inst__DOT__non_existent 
        = (1U & (~ ((0x300U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                    | ((0x304U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                       | ((0x305U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                          | ((0x340U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                             | ((0x341U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                | ((0x342U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                   | ((0x343U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                      | ((0x344U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                         | ((0x301U 
                                             == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                            | ((0x302U 
                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                               | ((0x303U 
                                                   == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                  | ((0x100U 
                                                      == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                     | ((0x104U 
                                                         == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                        | ((0x105U 
                                                            == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           | ((0x140U 
                                                               == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              | ((0x141U 
                                                                  == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                 | ((0x142U 
                                                                     == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                    | ((0x143U 
                                                                        == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                       | ((0x144U 
                                                                           == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                          | ((0x180U 
                                                                              == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                             | ((0xf11U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0xf12U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0xf13U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0xf14U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0xf15U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a0U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a2U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a4U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a6U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a8U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3aaU 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3acU 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3aeU 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3b0U 
                                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                & (0x3f0U 
                                                                                > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))))))))))))))))))))))))))))))))))))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_locked = 0U;
    if ((0x80U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
         [(0x3fU & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                    - (IData)(0x30U)))])) {
        vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_locked = 1U;
    } else if ((0x3fU > (0x3fU & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                  - (IData)(0x30U))))) {
        if (((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
              [(0x3fU & ((IData)(1U) + ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                        - (IData)(0x30U))))] 
              >> 7U) & (1U == (3U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                     [(0x3fU & ((IData)(1U) 
                                                + ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                   - (IData)(0x30U))))] 
                                     >> 3U))))) {
            vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_locked = 1U;
        }
    }
    if (((((((((0x3a0U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
               | (0x3a2U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
              | (0x3a4U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
             | (0x3a6U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
            | (0x3a8U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
           | (0x3aaU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
          | (0x3acU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
         | (0x3aeU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))) {
        if ((0x3a0U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [0U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [0U];
        } else if ((0x3a2U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [1U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [1U];
        } else if ((0x3a4U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [2U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [2U];
        } else if ((0x3a6U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [3U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [3U];
        } else if ((0x3a8U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [4U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [4U];
        } else if ((0x3aaU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [5U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [5U];
        } else if ((0x3acU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [6U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [6U];
        } else {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [7U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [7U];
        }
    } else {
        vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask = 0ULL;
        vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val = 0ULL;
    }
    vlSelf->__PVT__csr_file_inst__DOT__illegal_decode = 0U;
    if ((0x800000U & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])) {
        if ((0x200U & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            if ((0x100U & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
                if ((3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl))) {
                    vlSelf->__PVT__csr_file_inst__DOT__illegal_decode = 1U;
                }
            } else {
                vlSelf->__PVT__csr_file_inst__DOT__illegal_decode = 1U;
            }
        } else if ((0x100U & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            if ((1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl))) {
                vlSelf->__PVT__csr_file_inst__DOT__illegal_decode = 1U;
            }
        }
    }
    vlSelf->__PVT__csr_file_inst__DOT__illegal_exec = 0U;
    if (vlSelf->__Vcellinp__csr_file_inst__csr_en) {
        if ((((((((((((((((((((((((0x340U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                  & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl))) 
                                 | ((0x140U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                    & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                                | ((0x180U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                   & ((0U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                      | ((1U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                         & (IData)(
                                                   (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                    >> 0x14U)))))) 
                               | ((0x302U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                  & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                              | ((0x303U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                 & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                             | ((0x344U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                            | ((0x144U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                               & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                           | ((0x305U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                              & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                          | ((0x105U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                             & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                         | ((0x341U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                            & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                        | ((0x141U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                           & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                       | ((0x343U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                          & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                      | ((0x143U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                         & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                     | ((0x342U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                        & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                    | ((0x142U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                       & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                   | ((0x300U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                      & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                  | ((0x100U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                     & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                 | ((0x304U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                    & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                | ((0x104U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                   & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
               | ((IData)(vlSelf->__Vcellinp__csr_file_inst__trap_mret) 
                  & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
              | ((IData)(vlSelf->__Vcellinp__csr_file_inst__trap_sret) 
                 & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
             | ((IData)(vlSelf->__Vcellinp__csr_file_inst__trap_sret) 
                & ((1U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                   & (IData)((vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                              >> 0x16U)))))) {
            vlSelf->__PVT__csr_file_inst__DOT__illegal_exec = 1U;
        }
    }
    vlSelf->__PVT__flush_div_ = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) 
                                 | (IData)(vlSelf->__PVT__trap));
    vlSelf->__PVT__if1_if2_clr = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) 
                                  | ((IData)(vlSelf->__PVT__trap) 
                                     | ((IData)(vlSelf->__PVT__trap_ret_mem) 
                                        | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dbg_ret))));
    if (vlSelf->imm_gen_inst__DOT____Vcellinp__imm_19_to_12_mux__sel) {
        if (vlSelf->imm_gen_inst__DOT____Vcellinp__imm_19_to_12_mux__sel) {
            vlSelf->imm_gen_inst__DOT____Vcellout__imm_19_to_12_mux__out_ 
                = (0xffU & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                            >> 0xfU));
        }
    } else {
        vlSelf->imm_gen_inst__DOT____Vcellout__imm_19_to_12_mux__out_ 
            = (0xffU & (- (IData)((1U & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                         >> 2U)))));
    }
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
        = ((1U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_cmd))
            ? vlSelf->__Vcellinp__csr_file_inst__csr_wdata
            : ((2U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_cmd))
                ? (vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                   | vlSelf->__Vcellinp__csr_file_inst__csr_wdata)
                : ((3U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_cmd))
                    ? (vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                       & (~ vlSelf->__Vcellinp__csr_file_inst__csr_wdata))
                    : vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val)));
    vlSelf->__PVT__csr_file_inst__DOT__csrdata = ((0x800U 
                                                   & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                   ? 
                                                  (((0x3b0U 
                                                     <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                    & (0x3f0U 
                                                       > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                    ? 
                                                   vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                   [
                                                   (0x3fU 
                                                    & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                       - (IData)(0x30U)))]
                                                    : 0ULL)
                                                   : 
                                                  ((0x400U 
                                                    & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                    ? 
                                                   (((0x3b0U 
                                                      <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                     & (0x3f0U 
                                                        > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                     ? 
                                                    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                    [
                                                    (0x3fU 
                                                     & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                        - (IData)(0x30U)))]
                                                     : 0ULL)
                                                    : 
                                                   ((0x200U 
                                                     & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                     ? 
                                                    ((0x100U 
                                                      & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                      ? 
                                                     ((0x80U 
                                                       & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                       ? 
                                                      ((0x40U 
                                                        & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                        ? 
                                                       (((0x3b0U 
                                                          <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                         & (0x3f0U 
                                                            > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                         ? 
                                                        vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                        [
                                                        (0x3fU 
                                                         & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                            - (IData)(0x30U)))]
                                                         : 0ULL)
                                                        : 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [7U])
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [6U]))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [5U])
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [4U])))
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [3U])
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [2U]))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [1U])
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [0U])))))
                                                         : 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)))
                                                       : 
                                                      ((0x40U 
                                                        & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                        ? 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mip_reg))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__mtval_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mcause_reg)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__mepc_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mscratch_reg))))))
                                                        : 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           (((0x3b0U 
                                                              <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                             & (0x3f0U 
                                                                > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                             ? 
                                                            vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                            [
                                                            (0x3fU 
                                                             & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                - (IData)(0x30U)))]
                                                             : 0ULL)
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : vlSelf->__PVT__csr_file_inst__DOT__menvcfg_reg)
                                                             : 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)))
                                                           : 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL))
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__mtvec_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mie_reg))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__medeleg_reg)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 0x8000000000001105ULL
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg))))))))
                                                      : 
                                                     (((0x3b0U 
                                                        <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                       & (0x3f0U 
                                                          > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                       ? 
                                                      vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                      [
                                                      (0x3fU 
                                                       & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                          - (IData)(0x30U)))]
                                                       : 0ULL))
                                                     : 
                                                    ((0x100U 
                                                      & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                      ? 
                                                     ((0x80U 
                                                       & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                       ? 
                                                      ((0x40U 
                                                        & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                        ? 
                                                       (((0x3b0U 
                                                          <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                         & (0x3f0U 
                                                            > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                         ? 
                                                        vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                        [
                                                        (0x3fU 
                                                         & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                            - (IData)(0x30U)))]
                                                         : 0ULL)
                                                        : 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           (((0x3b0U 
                                                              <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                             & (0x3f0U 
                                                                > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                             ? 
                                                            vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                            [
                                                            (0x3fU 
                                                             & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                - (IData)(0x30U)))]
                                                             : 0ULL)
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : vlSelf->__PVT__csr_file_inst__DOT__satp_reg)))))))
                                                       : 
                                                      ((0x40U 
                                                        & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                        ? 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             (0x222ULL 
                                                              & (vlSelf->__PVT__csr_file_inst__DOT__mip_reg 
                                                                 & vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg))))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__stval_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__scause_reg)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__sepc_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__sscratch_reg))))))
                                                        : 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__stvec_reg
                                                              : 
                                                             (0x222ULL 
                                                              & (vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                                                 & vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg))))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             (0x122ULL 
                                                              & vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg)))))))))
                                                      : 
                                                     (((0x3b0U 
                                                        <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                       & (0x3f0U 
                                                          > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                       ? 
                                                      vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                      [
                                                      (0x3fU 
                                                       & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                          - (IData)(0x30U)))]
                                                       : 0ULL)))));
    vlSelf->__PVT__csr_rdata_mem = ((IData)(vlSelf->__PVT__csr_file_inst__DOT__illegal_decode)
                                     ? 0ULL : vlSelf->__PVT__csr_file_inst__DOT__csrdata);
    vlSelf->__PVT__illegal_inst_mem = (1U & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                              >> 0x11U) 
                                             | ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                 >> 0x17U) 
                                                & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__illegal_decode) 
                                                   | (IData)(vlSelf->__PVT__csr_file_inst__DOT__illegal_exec)))));
    vlSelf->__PVT__imm_id = ((IData)(vlSelf->__PVT__csr_inst_id)
                              ? (QData)((IData)((0x1fU 
                                                 & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                    >> 0x12U))))
                              : (((QData)((IData)((- (IData)(
                                                             (1U 
                                                              & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                                 >> 2U)))))) 
                                  << 0x20U) | (QData)((IData)(
                                                              ((0x80000000U 
                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                                   << 0x1dU)) 
                                                               | (((IData)(vlSelf->imm_gen_inst__DOT____Vcellout__imm_30_to_20_mux__out_) 
                                                                   << 0x14U) 
                                                                  | (((IData)(vlSelf->imm_gen_inst__DOT____Vcellout__imm_19_to_12_mux__out_) 
                                                                      << 0xcU) 
                                                                     | (((0xff800U 
                                                                          & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                              >> 0xcU) 
                                                                             & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__jal_id) 
                                                                                << 0xbU))) 
                                                                         | (0xfffff800U 
                                                                            & (((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                << 1U) 
                                                                                & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__branch_id) 
                                                                                << 0xbU)) 
                                                                               | ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                                                << 9U) 
                                                                                & (((IData)(vlSelf->__PVT__imm_gen_inst__DOT__i_type) 
                                                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_write_id)) 
                                                                                << 0xbU))))) 
                                                                        | ((0x7e0U 
                                                                            & (((~ 
                                                                                (- (IData)((IData)(vlSelf->__PVT__imm_gen_inst__DOT__u_type)))) 
                                                                                << 5U) 
                                                                               & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                                                << 9U) 
                                                                                | (0x1e0U 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))))) 
                                                                           | ((0x1eU 
                                                                               & (((~ 
                                                                                (- (IData)((IData)(vlSelf->__PVT__imm_gen_inst__DOT__u_type)))) 
                                                                                << 1U) 
                                                                                & ((((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                << 0x16U) 
                                                                                | (0x3ffffeU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0xaU))) 
                                                                                & ((- (IData)(
                                                                                ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__branch_id) 
                                                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_write_id)))) 
                                                                                << 1U)) 
                                                                                | (((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                << 9U) 
                                                                                | (0x1feU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                                & ((- (IData)(
                                                                                ((IData)(vlSelf->__PVT__imm_gen_inst__DOT__i_type) 
                                                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__jal_id)))) 
                                                                                << 1U))))) 
                                                                              | (((IData)(vlSelf->__PVT__imm_gen_inst__DOT__i_type) 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U)) 
                                                                                | ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0xaU) 
                                                                                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_write_id)))))))))))));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | (IData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x38U));
    vlSelf->__PVT__result_mem = ((0x80000U & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])
                                  ? 0ULL : (((((QData)((IData)(
                                                               vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                               << 0x2fU) 
                                              | (((QData)((IData)(
                                                                  vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[7U])) 
                                                  << 0xfU) 
                                                 | ((QData)((IData)(
                                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                                                    >> 0x11U))) 
                                             & (- (QData)((IData)(vlSelf->__PVT__alu_to_reg_mem)))) 
                                            | (((((QData)((IData)(
                                                                  vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x11U])) 
                                                  << 0x3dU) 
                                                 | (((QData)((IData)(
                                                                     vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x10U])) 
                                                     << 0x1dU) 
                                                    | ((QData)((IData)(
                                                                       vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xfU])) 
                                                       >> 3U))) 
                                                & (- (QData)((IData)(
                                                                     (1U 
                                                                      & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                                         >> 0x1aU)))))) 
                                               | (((((QData)((IData)(
                                                                     vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                                                     << 0x2fU) 
                                                    | (((QData)((IData)(
                                                                        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[9U])) 
                                                        << 0xfU) 
                                                       | ((QData)((IData)(
                                                                          vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                                          >> 0x11U))) 
                                                   & (- (QData)((IData)(
                                                                        (1U 
                                                                         & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                                            >> 0x19U)))))) 
                                                  | (vlSelf->__PVT__csr_rdata_mem 
                                                     & (- (QData)((IData)(
                                                                          (1U 
                                                                           & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                                              >> 0x17U))))))))));
    __Vtableidx6 = ((0x1fff80U & (((3U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                   << 7U) & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                             >> 0xbU))) 
                    | ((0xfffc0U & (((1U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                     << 6U) & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                               >> 0xcU))) 
                       | ((0x7ffe0U & (((0U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                        << 5U) & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                  >> 0xdU))) 
                          | ((0x10U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                       >> 0xbU)) | 
                             (((IData)(vlSelf->__PVT__illegal_inst_mem) 
                               << 3U) | ((4U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                                >> 4U)) 
                                         | ((2U & (
                                                   vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                                   >> 4U)) 
                                            | (1U & 
                                               (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                                >> 5U)))))))));
    vlSelf->__Vcellout__exception_encoder_inst__exception_code_o 
        = Vtb_top__ConstPool__TABLE_hce6a9c2e_0[__Vtableidx6];
    vlSelf->__PVT__exception_mem = (1U & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                           >> 5U) | (IData)(
                                                            (((0U 
                                                               != 
                                                               (0x60U 
                                                                & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U])) 
                                                              | (0U 
                                                                 != 
                                                                 (0x48000U 
                                                                  & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U]))) 
                                                             | (IData)(vlSelf->__PVT__illegal_inst_mem)))));
}
