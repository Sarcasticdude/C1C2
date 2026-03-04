// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_soc_top__Pz1_D1000_I4000.h"

extern const VlUnpacked<CData/*3:0*/, 32> Vtb_top__ConstPool__TABLE_hbed6915f_0;

VL_ATTR_COLD void Vtb_top_soc_top__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__0(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__0\n"); );
    // Init
    CData/*0:0*/ spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0;
    spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0 = 0;
    CData/*0:0*/ spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0;
    spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0 = 0;
    CData/*4:0*/ __Vtableidx3;
    __Vtableidx3 = 0;
    VlWide<3>/*95:0*/ __Vtemp_1;
    // Body
    vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_sel 
        = ((0x1fU == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)) 
           | (0U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__busy 
        = ((0U != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
           && (1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)));
    vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp)));
    vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp)));
    vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp)));
    vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp)));
    vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp)));
    vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp)));
    vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp)));
    vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp)));
    vlSelf->__PVT__ram_arready = (0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__aasize 
        = (7U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                 >> 0x14U));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__aapostincrement 
        = (1U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                 >> 0x13U));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__cmdtype 
        = (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
           >> 0x18U);
    if ((0U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))) {
        vlSelf->__Vcellout__debug_top_inst__am_do_o = 0U;
        vlSelf->__Vcellout__debug_top_inst__ar_do_o = 0U;
        vlSelf->__PVT__dbg_am_st = 0U;
        vlSelf->__PVT__dbg_ar_ad = 0U;
        vlSelf->__PVT__dbg_am_ad = 0U;
    } else if ((1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))) {
        vlSelf->__Vcellout__debug_top_inst__am_do_o 
            = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0;
        vlSelf->__Vcellout__debug_top_inst__ar_do_o 
            = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0;
        vlSelf->__PVT__dbg_am_st = (7U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                          >> 0x14U));
        vlSelf->__PVT__dbg_ar_ad = (0xffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command);
        vlSelf->__PVT__dbg_am_ad = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data1;
    } else {
        vlSelf->__Vcellout__debug_top_inst__am_do_o = 0U;
        vlSelf->__Vcellout__debug_top_inst__ar_do_o = 0U;
        vlSelf->__PVT__dbg_am_st = 0U;
        vlSelf->__PVT__dbg_ar_ad = 0U;
        vlSelf->__PVT__dbg_am_ad = 0U;
    }
    vlSelf->__Vcellinp__rom_inst_reg__reset_n = ((~ 
                                                  (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                                                   >> 1U)) 
                                                 & (IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD));
    vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst = (1U 
                                                  & ((~ (IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)) 
                                                     | (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                                                        >> 1U)));
    vlSelf->spi1__DOT__rfifo__DOT____VdfgTmp_hbf3f7ff0__0 
        = ((IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp) 
           == (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp));
    vlSelf->spi2__DOT__rfifo__DOT____VdfgTmp_hbf3f7ff0__0 
        = ((IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp) 
           == (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp));
    vlSelf->__PVT__spi1__DOT__espr = ((0xcU & ((IData)(vlSelf->__PVT__spi1__DOT__sper) 
                                               << 2U)) 
                                      | (3U & (IData)(vlSelf->__PVT__spi1__DOT__spcr)));
    vlSelf->__PVT__spi2__DOT__espr = ((0xcU & ((IData)(vlSelf->__PVT__spi2__DOT__sper) 
                                               << 2U)) 
                                      | (3U & (IData)(vlSelf->__PVT__spi2__DOT__spcr)));
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__go 
        = ((~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__done)) 
           & (0U != (0x70U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))));
    if (vlSelf->__PVT__sel_boot_rom_ff) {
        if (vlSelf->__PVT__sel_boot_rom_ff) {
            vlSelf->__PVT__inst = vlSelf->__PVT__rom_inst_reg__DOT__n_bit_reg;
        }
    } else {
        vlSelf->__PVT__inst = ((0U != vlSelf->__PVT__imem_addr2_ff)
                                ? (IData)((vlSelf->__PVT__wb_s2m_imem_dat 
                                           >> 0x20U))
                                : (IData)(vlSelf->__PVT__wb_s2m_imem_dat));
    }
    vlSelf->__PVT__timer_irq = ((((QData)((IData)(vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_hi)) 
                                  << 0x20U) | (QData)((IData)(vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo))) 
                                >= (((QData)((IData)(vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi)) 
                                     << 0x20U) | (QData)((IData)(vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo))));
    __Vtableidx3 = (((IData)(vlSymsp->TOP__tb_top.__PVT__I_TMS_PAD) 
                     << 4U) | (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate));
    vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__nstate 
        = Vtb_top__ConstPool__TABLE_hbed6915f_0[__Vtableidx3];
    vlSelf->__PVT__en_gpio = ((0xffff8000U & vlSelf->__PVT__gpio_module__DOT__rgpio_oe) 
                              | ((0x4000U & (((0x4000U 
                                               & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                               ? (IData)(vlSelf->__PVT__o_sda_oen)
                                               : (vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                                                  >> 0xeU)) 
                                             << 0xeU)) 
                                 | ((0x2000U & (((0x2000U 
                                                  & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                  ? (IData)(vlSelf->__PVT__o_scl_oen)
                                                  : 
                                                 (vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                                                  >> 0xdU)) 
                                                << 0xdU)) 
                                    | ((0x1000U & (
                                                   ((~ 
                                                     ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                      >> 0xcU)) 
                                                    << 0xcU) 
                                                   & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                       | ((0x800U & 
                                           (((~ ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                 >> 0xbU)) 
                                             << 0xbU) 
                                            & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                          | ((0x400U 
                                              & (((~ 
                                                   ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                    >> 0xaU)) 
                                                  << 0xaU) 
                                                 & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                             | ((0x200U 
                                                 & ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                    | vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                | ((0x100U 
                                                    & (((~ 
                                                         ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                          >> 8U)) 
                                                        << 8U) 
                                                       & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                   | ((0x80U 
                                                       & ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                          | vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                      | ((0x40U 
                                                          & (((~ 
                                                               ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                >> 6U)) 
                                                              << 6U) 
                                                             & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                         | ((0x20U 
                                                             & (((0x20U 
                                                                  & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                  ? 
                                                                 ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                                  >> 3U)
                                                                  : 
                                                                 (vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                                                                  >> 5U)) 
                                                                << 5U)) 
                                                            | ((0x10U 
                                                                & (((~ 
                                                                     ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                      >> 4U)) 
                                                                    << 4U) 
                                                                   & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                               | ((8U 
                                                                   & (((~ 
                                                                        ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                         >> 3U)) 
                                                                       << 3U) 
                                                                      & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                                  | ((4U 
                                                                      & (((~ 
                                                                           ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                            >> 2U)) 
                                                                          << 2U) 
                                                                         & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                                     | ((2U 
                                                                         & ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                            | vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                                        | (1U 
                                                                           & ((~ (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg)) 
                                                                              & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)))))))))))))))));
    vlSelf->__PVT__ptc_top_inst__DOT__hrc_match = ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                   & (vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr 
                                                      == vlSelf->__PVT__ptc_top_inst__DOT__rptc_hrc));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 0U;
    if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_q)))) {
        if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 1U;
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 0U;
    if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_q)))) {
        if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 1U;
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 0U;
    if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_q)))) {
        if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 1U;
        }
    }
    spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0 = 
        ((IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp) 
         == (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp));
    spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0 = 
        ((IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp) 
         == (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp));
    vlSelf->__PVT__debug_top_inst__DOT__dmi_rd_sync 
        = (IData)((2U == (6U & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__rden))));
    vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync 
        = (IData)((2U == (6U & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__wren))));
    vlSelf->plic_inst__DOT____Vcellinp__gw__BRA__3__KET____DOT__gateway_i__int_in 
        = (0U != (vlSelf->__PVT__gpio_module__DOT__rgpio_ie 
                  & vlSelf->__PVT__gpio_module__DOT__rgpio_is));
    vlSelf->__PVT__ptc_top_inst__DOT__lrc_match = ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                   & (vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr 
                                                      == vlSelf->__PVT__ptc_top_inst__DOT__rptc_lrc));
    vlSelf->__Vcellout__debug_top_inst__ar_wr_o = (
                                                   (0U 
                                                    != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                   && ((1U 
                                                        == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                       && (IData)(
                                                                  (0x30000U 
                                                                   == 
                                                                   (0x30000U 
                                                                    & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command)))));
    vlSelf->__Vcellout__debug_top_inst__ar_en_o = (
                                                   (0U 
                                                    != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                   && ((1U 
                                                        == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                       && (IData)(
                                                                  (0x20000U 
                                                                   == 
                                                                   (0xff020000U 
                                                                    & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command)))));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[1U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 1U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [0U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[2U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 2U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [1U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[3U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 3U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [2U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[4U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 4U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [3U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[5U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 5U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [4U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[6U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 6U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [5U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[7U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 7U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [6U]);
    vlSelf->__Vcellout__debug_top_inst__am_wr_o = (
                                                   (0U 
                                                    != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                   && ((1U 
                                                        == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                       && (1U 
                                                           & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                                              >> 0x10U))));
    vlSelf->__Vcellout__debug_top_inst__am_en_o = (
                                                   (0U 
                                                    != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                   && ((1U 
                                                        == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                       && (2U 
                                                           == 
                                                           (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                                            >> 0x18U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0x3ffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xc0000U & (((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
                           << 0x13U) | ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                        << 0x12U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xf01ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xe03ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xffc00U & (0xc00U | (0xf000U & (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q) 
                                                >> 
                                                (7U 
                                                 & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q), 2U))) 
                                               << 0xcU)))));
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x10000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o 
        = ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))
            ? (0xfffU & (IData)((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                                 >> (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))))
            : 0U);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0x3ffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xc0000U & (((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
                           << 0x13U) | ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                        << 0x12U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0x3ffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xc0000U & (((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
                           << 0x13U) | ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                        << 0x12U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xf01ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xe03ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xffc00U & (0xc00U | (0xf000U & (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q) 
                                                >> 
                                                (7U 
                                                 & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q), 2U))) 
                                               << 0xcU)))));
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x10000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xf01ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xe03ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xffc00U & (0xc00U | (0xf000U & (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q) 
                                                >> 
                                                (7U 
                                                 & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q), 2U))) 
                                               << 0xcU)))));
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x10000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o 
        = ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))
            ? (0xfffU & (IData)((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                                 >> (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))))
            : 0U);
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o 
        = ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))
            ? (0xfffU & (IData)((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                                 >> (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))))
            : 0U);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[1U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 1U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 1U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [0U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[2U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 2U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 2U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [1U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[3U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 3U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 3U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [2U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[4U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 4U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 4U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [3U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[5U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 5U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 5U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [4U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[6U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 6U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 6U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [5U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[7U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 7U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 7U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [6U]));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[5U] 
        = ((0xfU & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[5U]) 
           | (0xfff0U & (((0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)) 
                          << 0xfU) | (((0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q)) 
                                       << 0xeU) | (
                                                   ((1U 
                                                     == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)) 
                                                    << 0xdU) 
                                                   | (((IData)(vlSelf->__PVT__ram_bvalid) 
                                                       << 0xcU) 
                                                      | (((IData)(vlSelf->__PVT__ram_bid) 
                                                          << 6U) 
                                                         | ((IData)(vlSelf->__PVT__ram_bresp) 
                                                            << 4U))))))));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | (IData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                             [(0xffffU & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q)])));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(1U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 8U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(2U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x10U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(3U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x18U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(4U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x20U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(5U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x28U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(6U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x30U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffffffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(7U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x38U));
    __Vtemp_1[1U] = (((IData)(((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[7U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[6U])))
                                    : (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[5U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[4U]))))
                                : ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[3U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[2U])))
                                    : (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[1U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[0U])))))) 
                      >> 0x17U) | ((IData)((((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                              ? ((1U 
                                                  & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                                  ? 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[7U])) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[6U])))
                                                  : 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[5U])) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[4U]))))
                                              : ((1U 
                                                  & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                                  ? 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[3U])) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[2U])))
                                                  : 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[1U])) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[0U]))))) 
                                            >> 0x20U)) 
                                   << 9U));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[9U] 
        = (0x1feU | (((IData)(((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[7U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[6U])))
                                    : (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[5U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[4U]))))
                                : ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[3U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[2U])))
                                    : (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[1U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[0U])))))) 
                      << 9U) | (3U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xaU] 
        = __Vtemp_1[1U];
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xbU] 
        = ((0xfffffc00U & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xbU]) 
           | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__awvalid_q) 
               << 9U) | ((IData)((((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                        ? (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[7U])) 
                                            << 0x20U) 
                                           | (QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[6U])))
                                        : (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[5U])) 
                                            << 0x20U) 
                                           | (QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[4U]))))
                                    : ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                        ? (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[3U])) 
                                            << 0x20U) 
                                           | (QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[2U])))
                                        : (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[1U])) 
                                            << 0x20U) 
                                           | (QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[0U]))))) 
                                  >> 0x20U)) >> 0x17U)));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xbU] 
        = ((0x7ffU & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xbU]) 
           | ((IData)((0x18000000ULL | (QData)((IData)(
                                                       (0x400000U 
                                                        | (((IData)(vlSelf->__PVT__dcache_axi_awsize_o) 
                                                            << 0x18U) 
                                                           | (((IData)(vlSelf->__PVT__dcache_axi_awlock_o) 
                                                               << 0x15U) 
                                                              | (((IData)(vlSelf->__PVT__dcache_axi_awcache_o) 
                                                                  << 0x11U) 
                                                                 | ((IData)(vlSelf->__PVT__dcache_axi_awprot_o) 
                                                                    << 0xeU))))))))) 
              << 0xbU));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xcU] 
        = (((IData)((0x18000000ULL | (QData)((IData)(
                                                     (0x400000U 
                                                      | (((IData)(vlSelf->__PVT__dcache_axi_awsize_o) 
                                                          << 0x18U) 
                                                         | (((IData)(vlSelf->__PVT__dcache_axi_awlock_o) 
                                                             << 0x15U) 
                                                            | (((IData)(vlSelf->__PVT__dcache_axi_awcache_o) 
                                                                << 0x11U) 
                                                               | ((IData)(vlSelf->__PVT__dcache_axi_awprot_o) 
                                                                  << 0xeU))))))))) 
            >> 0x15U) | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_addr_q 
                          << 0xeU) | ((IData)(((0x18000000ULL 
                                                | (QData)((IData)(
                                                                  (0x400000U 
                                                                   | (((IData)(vlSelf->__PVT__dcache_axi_awsize_o) 
                                                                       << 0x18U) 
                                                                      | (((IData)(vlSelf->__PVT__dcache_axi_awlock_o) 
                                                                          << 0x15U) 
                                                                         | (((IData)(vlSelf->__PVT__dcache_axi_awcache_o) 
                                                                             << 0x11U) 
                                                                            | ((IData)(vlSelf->__PVT__dcache_axi_awprot_o) 
                                                                               << 0xeU)))))))) 
                                               >> 0x20U)) 
                                      << 0xbU)));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU] 
        = (0x40000U | ((0xfff00000U & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU]) 
                       | (((0x7ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_addr_q 
                                      >> 0x12U)) | 
                           ((IData)(((0x18000000ULL 
                                      | (QData)((IData)(
                                                        (0x400000U 
                                                         | (((IData)(vlSelf->__PVT__dcache_axi_awsize_o) 
                                                             << 0x18U) 
                                                            | (((IData)(vlSelf->__PVT__dcache_axi_awlock_o) 
                                                                << 0x15U) 
                                                               | (((IData)(vlSelf->__PVT__dcache_axi_awcache_o) 
                                                                   << 0x11U) 
                                                                  | ((IData)(vlSelf->__PVT__dcache_axi_awprot_o) 
                                                                     << 0xeU)))))))) 
                                     >> 0x20U)) >> 0x15U)) 
                          | (0x3800U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_addr_q 
                                        >> 0x12U)))));
    vlSelf->__PVT__spi1__DOT__wfempty = ((~ (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__gb)) 
                                         & (IData)(spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0));
    vlSelf->__PVT__spi1__DOT__wffull = ((IData)(spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0) 
                                        & (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__gb));
    vlSelf->__PVT__spi2__DOT__wfempty = ((~ (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__gb)) 
                                         & (IData)(spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0));
    vlSelf->__PVT__spi2__DOT__wffull = ((IData)(spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0) 
                                        & (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__gb));
    vlSelf->__Vcellinp__plic_inst__int_sources = (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__int_o) 
                                                   << 6U) 
                                                  | (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_0.__PVT__int_o) 
                                                      << 5U) 
                                                     | (((IData)(vlSelf->__PVT__spi_flash_irq) 
                                                         << 4U) 
                                                        | (((IData)(vlSelf->__PVT__spi2_irq) 
                                                            << 3U) 
                                                           | (((IData)(vlSelf->plic_inst__DOT____Vcellinp__gw__BRA__3__KET____DOT__gateway_i__int_in) 
                                                               << 2U) 
                                                              | (((IData)(vlSelf->__PVT__i2c_irq) 
                                                                  << 1U) 
                                                                 | (1U 
                                                                    & ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                                       >> 6U))))))));
    vlSelf->__PVT__ptc_top_inst__DOT__restart = (1U 
                                                 & (((~ 
                                                      ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                       >> 4U)) 
                                                     & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__lrc_match)) 
                                                    | ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                       >> 7U)));
    vlSelf->__PVT__ptc_top_inst__DOT__int_match = (
                                                   ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__lrc_match) 
                                                    | (IData)(vlSelf->__PVT__ptc_top_inst__DOT__hrc_match)) 
                                                   & ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                      >> 5U));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xfff00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
        = (0xadcab1ecU | (3U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0xa11ab1ebU;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xffe00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xfffffU & (0xcU | (0xf0U & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o) 
                                           >> 4U)))));
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x100U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            = ((0xfffffffdU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]) 
               | ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q))) 
                  << 1U));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xfff00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
        = (0xadcab1ecU | (3U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0xa11ab1ebU;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xffe00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xfffffU & (0xcU | (0xf0U & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o) 
                                           >> 4U)))));
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x100U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            = ((0xfffffffdU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]) 
               | ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q))) 
                  << 1U));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xfff00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
        = (0xadcab1ecU | (3U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0xa11ab1ebU;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xffe00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xfffffU & (0xcU | (0xf0U & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o) 
                                           >> 4U)))));
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x100U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            = ((0xfffffffdU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]) 
               | ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q))) 
                  << 1U));
    }
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[2U] 
        = ((0x1ffffffU & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[2U]) 
           | (((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
               << 0x1cU) | (((IData)(vlSelf->__PVT__ram_rresp) 
                             << 0x1aU) | ((IData)(vlSelf->__PVT__ram_rlast) 
                                          << 0x19U))));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[3U] 
        = (((0x1ffffffU & ((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
                           >> 4U)) | ((0x1ffffffU & 
                                       ((IData)(vlSelf->__PVT__ram_rresp) 
                                        >> 6U)) | ((IData)(vlSelf->__PVT__ram_rlast) 
                                                   >> 7U))) 
           | ((0xe000000U & ((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
                             >> 4U)) | ((IData)((vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
                                                 >> 0x20U)) 
                                        << 0x1cU)));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[4U] 
        = ((0x1ffffffU & ((IData)((vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
                                   >> 0x20U)) >> 4U)) 
           | (((IData)(vlSelf->__PVT__ram_rid) << 0x1cU) 
              | (0xe000000U & ((IData)((vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
                                        >> 0x20U)) 
                               >> 4U))));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[5U] 
        = ((0xfff8U & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[5U]) 
           | (0xffffU & ((0x1fffffcU & ((IData)(vlSelf->__PVT__ram_rvalid) 
                                        << 2U)) | (0x1ffffffU 
                                                   & ((IData)(vlSelf->__PVT__ram_rid) 
                                                      >> 4U)))));
}

VL_ATTR_COLD void Vtb_top_soc_top__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__1(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___stl_sequent__TOP__tb_top__DUT__1\n"); );
    // Body
    vlSelf->__PVT__o_gpio = ((0xffff8000U & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                             | ((((1U & (~ ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                            >> 0xeU))) 
                                  && (1U & (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                            >> 0xeU))) 
                                 << 0xeU) | ((((1U 
                                                & (~ 
                                                   ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                    >> 0xdU))) 
                                               && (1U 
                                                   & (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                      >> 0xdU))) 
                                              << 0xdU) 
                                             | ((0x1000U 
                                                 & (((0x1000U 
                                                      & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                      ? 
                                                     (~ 
                                                      ((IData)(vlSelf->__PVT__spi1__DOT__ss_r) 
                                                       >> 1U))
                                                      : 
                                                     (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                      >> 0xcU)) 
                                                    << 0xcU)) 
                                                | ((0x800U 
                                                    & (((0x800U 
                                                         & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                         ? 
                                                        (~ (IData)(vlSelf->__PVT__spi1__DOT__ss_r))
                                                         : 
                                                        (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                         >> 0xbU)) 
                                                       << 0xbU)) 
                                                   | ((0x400U 
                                                       & (((0x400U 
                                                            & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                            ? (IData)(vlSelf->__PVT__o_flash_sclk)
                                                            : 
                                                           (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                            >> 0xaU)) 
                                                          << 0xaU)) 
                                                      | ((0x200U 
                                                          & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                                                         | ((0x100U 
                                                             & (((0x100U 
                                                                  & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                  ? 
                                                                 ((IData)(vlSelf->__PVT__spi1__DOT__treg) 
                                                                  >> 7U)
                                                                  : 
                                                                 (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                  >> 8U)) 
                                                                << 8U)) 
                                                            | ((0x80U 
                                                                & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                                                               | ((0x40U 
                                                                   & (((0x40U 
                                                                        & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                        ? 
                                                                       (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__regs__DOT__mcr) 
                                                                         >> 4U) 
                                                                        | (IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__regs__DOT__serial_out))
                                                                        : 
                                                                       (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                        >> 6U)) 
                                                                      << 6U)) 
                                                                  | ((0x20U 
                                                                      & (((0x20U 
                                                                           & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                           ? (IData)(vlSelf->__PVT__pwm_pad_o)
                                                                           : 
                                                                          (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                           >> 5U)) 
                                                                         << 5U)) 
                                                                     | ((0x10U 
                                                                         & (((0x10U 
                                                                              & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                              ? 
                                                                             (~ 
                                                                              ((IData)(vlSelf->__PVT__spi2__DOT__ss_r) 
                                                                               >> 1U))
                                                                              : 
                                                                             (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                              >> 4U)) 
                                                                            << 4U)) 
                                                                        | ((8U 
                                                                            & (((8U 
                                                                                & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                                 ? 
                                                                                (~ (IData)(vlSelf->__PVT__spi2__DOT__ss_r))
                                                                                 : 
                                                                                (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                                >> 3U)) 
                                                                               << 3U)) 
                                                                           | ((4U 
                                                                               & (((4U 
                                                                                & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                                 ? (IData)(vlSelf->__PVT__o_sclk)
                                                                                 : 
                                                                                (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                                >> 2U)) 
                                                                                << 2U)) 
                                                                              | ((2U 
                                                                                & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                                                                                | (1U 
                                                                                & ((1U 
                                                                                & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                                 ? 
                                                                                ((IData)(vlSelf->__PVT__spi2__DOT__treg) 
                                                                                >> 7U)
                                                                                 : vlSelf->__PVT__gpio_module__DOT__rgpio_out)))))))))))))))));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0U] 
        = ((7U & vlSelf->__PVT__axi_intercon__DOT__masters_req[0U]) 
           | ((IData)((0x6d0000ULL | ((QData)((IData)(
                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                      << 0x1dU))) << 3U));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[1U] 
        = (((IData)((0x6d0000ULL | ((QData)((IData)(
                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                    << 0x1dU))) >> 0x1dU) 
           | ((IData)(((0x6d0000ULL | ((QData)((IData)(
                                                       vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                       << 0x1dU)) >> 0x20U)) 
              << 3U));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[2U] 
        = ((0xffffffc0U & vlSelf->__PVT__axi_intercon__DOT__masters_req[2U]) 
           | ((IData)(((0x6d0000ULL | ((QData)((IData)(
                                                       vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                       << 0x1dU)) >> 0x20U)) 
              >> 0x1dU));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0U] 
        = (1U | ((0xfffffffcU & vlSelf->__PVT__axi_intercon__DOT__masters_req[0U]) 
                 | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__outport_arvalid_o) 
                    << 1U)));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[6U] 
        = ((0xfffffffU & vlSelf->__PVT__axi_intercon__DOT__masters_req[6U]) 
           | ((IData)((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                        << 0x1dU) | (QData)((IData)(
                                                    (0x610000U 
                                                     | (((IData)(vlSelf->__PVT__dcache_axi_arsize_o) 
                                                         << 0x12U) 
                                                        | (((IData)(vlSelf->__PVT__dcache_axi_arlock_o) 
                                                            << 0xfU) 
                                                           | (((IData)(vlSelf->__PVT__dcache_axi_arcache_o) 
                                                               << 0xbU) 
                                                              | ((IData)(vlSelf->__PVT__dcache_axi_arprot_o) 
                                                                 << 8U))))))))) 
              << 0x1cU));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[7U] 
        = (((IData)((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                      << 0x1dU) | (QData)((IData)((0x610000U 
                                                   | (((IData)(vlSelf->__PVT__dcache_axi_arsize_o) 
                                                       << 0x12U) 
                                                      | (((IData)(vlSelf->__PVT__dcache_axi_arlock_o) 
                                                          << 0xfU) 
                                                         | (((IData)(vlSelf->__PVT__dcache_axi_arcache_o) 
                                                             << 0xbU) 
                                                            | ((IData)(vlSelf->__PVT__dcache_axi_arprot_o) 
                                                               << 8U))))))))) 
            >> 4U) | ((IData)(((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                 << 0x1dU) | (QData)((IData)(
                                                             (0x610000U 
                                                              | (((IData)(vlSelf->__PVT__dcache_axi_arsize_o) 
                                                                  << 0x12U) 
                                                                 | (((IData)(vlSelf->__PVT__dcache_axi_arlock_o) 
                                                                     << 0xfU) 
                                                                    | (((IData)(vlSelf->__PVT__dcache_axi_arcache_o) 
                                                                        << 0xbU) 
                                                                       | ((IData)(vlSelf->__PVT__dcache_axi_arprot_o) 
                                                                          << 8U)))))))) 
                               >> 0x20U)) << 0x1cU));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[8U] 
        = (0x20000000U | ((0x80000000U & vlSelf->__PVT__axi_intercon__DOT__masters_req[8U]) 
                          | (((IData)(((((QData)((IData)(
                                                         vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                         << 0x1dU) 
                                        | (QData)((IData)(
                                                          (0x610000U 
                                                           | (((IData)(vlSelf->__PVT__dcache_axi_arsize_o) 
                                                               << 0x12U) 
                                                              | (((IData)(vlSelf->__PVT__dcache_axi_arlock_o) 
                                                                  << 0xfU) 
                                                                 | (((IData)(vlSelf->__PVT__dcache_axi_arcache_o) 
                                                                     << 0xbU) 
                                                                    | ((IData)(vlSelf->__PVT__dcache_axi_arprot_o) 
                                                                       << 8U)))))))) 
                                       >> 0x20U)) >> 4U) 
                             | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_active_q) 
                                << 0x1eU))));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[4U] 
        = (0x3ffffU & vlSelf->__PVT__axi_intercon__DOT__masters_req[4U]);
    vlSelf->__PVT__axi_intercon__DOT__masters_req[5U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__masters_req[6U] 
        = (0x2000000U | ((0xf8000000U & vlSelf->__PVT__axi_intercon__DOT__masters_req[6U]) 
                         | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__outport_arvalid_o) 
                            << 0x1aU)));
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) {
        vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3 
            = vlSelf->__PVT__dbg_am_st;
        vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_ 
            = (3U & (3U & (IData)(vlSelf->__PVT__dbg_am_st)));
        vlSelf->__PVT__wb_m2s_io_we = (1U & (IData)(vlSelf->__Vcellout__debug_top_inst__am_wr_o));
    } else {
        vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3 
            = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_op_mem;
        vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_ 
            = (3U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_op_mem));
        vlSelf->__PVT__wb_m2s_io_we = (1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_aw_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_aw_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_aw_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[6U] 
                           << 0xbU) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[5U] 
                                       >> 0x15U))) 
         & (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[6U] 
                            << 0xbU) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[5U] 
                                        >> 0x15U))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_aw_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_aw_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_aw_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_ar_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_ar_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_ar_decode__idx_o = 0U;
    if (((0x80000000U <= vlSelf->__PVT__axi_intercon__DOT__masters_req[1U]) 
         & (0x8000c000U > vlSelf->__PVT__axi_intercon__DOT__masters_req[1U]))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_ar_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_ar_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_ar_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_aw_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_aw_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_aw_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU] 
                           << 0x12U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0xcU] 
                                        >> 0xeU))) 
         & (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU] 
                            << 0x12U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0xcU] 
                                         >> 0xeU))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_aw_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_aw_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_aw_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_ar_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_ar_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_ar_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[8U] 
                           << 7U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[7U] 
                                     >> 0x19U))) & 
         (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[8U] 
                          << 7U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[7U] 
                                    >> 0x19U))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_ar_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_ar_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_ar_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_aw_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_aw_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_aw_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0x14U] 
                           << 0x19U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0x13U] 
                                        >> 7U))) & 
         (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0x14U] 
                          << 0x19U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0x13U] 
                                       >> 7U))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_aw_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_aw_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_aw_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_ar_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_ar_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_ar_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0xfU] 
                           << 0xeU) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0xeU] 
                                       >> 0x12U))) 
         & (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0xfU] 
                            << 0xeU) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0xeU] 
                                        >> 0x12U))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_ar_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_ar_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_ar_decode__idx_o = 1U;
    }
    vlSelf->__PVT__i2c_master_inst__DOT__wb_wacc = 
        ((IData)(vlSelf->__PVT__wb_s2m_i2c_ack) & (IData)(vlSelf->__PVT__wb_m2s_io_we));
}
