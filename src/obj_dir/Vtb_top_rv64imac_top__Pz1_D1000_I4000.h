// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_RV64IMAC_TOP__PZ1_D1000_I4000_H_
#define VERILATED_VTB_TOP_RV64IMAC_TOP__PZ1_D1000_I4000_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"
class Vtb_top_data_path__Pz1_D1000_I4000;
class Vtb_top_l2_cache_32;


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_rv64imac_top__Pz1_D1000_I4000 final : public VerilatedModule {
  public:
    // CELLS
    Vtb_top_data_path__Pz1_D1000_I4000* data_path_inst;
    Vtb_top_l2_cache_32* u_icache;

    // DESIGN SPECIFIC STATE
    // Anonymous structures to workaround compiler member-count bugs
    struct {
        VL_IN8(__PVT__clk,0,0);
        VL_IN8(__PVT__reset_n,0,0);
        VL_OUT8(__PVT__mem_write_mem,0,0);
        VL_OUT8(__PVT__mem_op_mem,2,0);
        VL_OUT8(__PVT__mem_read_mem,0,0);
        VL_OUT8(__PVT__mem_wsel_mem,7,0);
        VL_IN8(__PVT__mem_ack_mem,0,0);
        VL_IN8(__PVT__mem_err_mem,0,0);
        VL_IN8(__PVT__stall_pipl,0,0);
        VL_OUT8(__PVT__if_id_reg_en,0,0);
        VL_IN8(__PVT__timer_irq,0,0);
        VL_IN8(__PVT__external_irq,0,0);
        VL_IN8(__PVT__msip_out,0,0);
        VL_OUT8(__PVT__core_resumeack,0,0);
        VL_OUT8(__PVT__core_running,0,0);
        VL_OUT8(__PVT__core_halted,0,0);
        VL_IN8(__PVT__dbg_haltreq,0,0);
        VL_IN8(__PVT__dbg_resumereq,0,0);
        VL_IN8(__PVT__dbg_ar_en,0,0);
        VL_IN8(__PVT__dbg_ar_wr,0,0);
        VL_OUT8(__PVT__dbg_ar_done,0,0);
        VL_OUT8(__PVT__dcache_axi_awvalid_o,0,0);
        VL_IN8(__PVT__dcache_axi_awready_i,0,0);
        VL_OUT8(__PVT__dcache_axi_awid_o,3,0);
        VL_OUT8(__PVT__dcache_axi_awlen_o,7,0);
        VL_OUT8(__PVT__dcache_axi_awburst_o,1,0);
        VL_OUT8(__PVT__dcache_axi_wvalid_o,0,0);
        VL_IN8(__PVT__dcache_axi_wready_i,0,0);
        VL_OUT8(__PVT__dcache_axi_wstrb_o,7,0);
        VL_OUT8(__PVT__dcache_axi_wlast_o,0,0);
        VL_IN8(__PVT__dcache_axi_bvalid_i,0,0);
        VL_OUT8(__PVT__dcache_axi_bready_o,0,0);
        VL_IN8(__PVT__dcache_axi_bresp_i,1,0);
        VL_IN8(__PVT__dcache_axi_bid_i,3,0);
        VL_OUT8(__PVT__dcache_axi_arvalid_o,0,0);
        VL_IN8(__PVT__dcache_axi_arready_i,0,0);
        VL_OUT8(__PVT__dcache_axi_arid_o,3,0);
        VL_OUT8(__PVT__dcache_axi_arlen_o,7,0);
        VL_OUT8(__PVT__dcache_axi_arburst_o,1,0);
        VL_IN8(__PVT__dcache_axi_rvalid_i,0,0);
        VL_OUT8(__PVT__dcache_axi_rready_o,0,0);
        VL_IN8(__PVT__dcache_axi_rresp_i,1,0);
        VL_IN8(__PVT__dcache_axi_rid_i,3,0);
        VL_IN8(__PVT__dcache_axi_rlast_i,0,0);
        VL_OUT8(__PVT__icache_axi_arvalid_o,0,0);
        VL_IN8(__PVT__icache_axi_arready_i,0,0);
        VL_OUT8(__PVT__icache_axi_arid_o,3,0);
        VL_OUT8(__PVT__icache_axi_arlen_o,7,0);
        VL_OUT8(__PVT__icache_axi_arburst_o,1,0);
        VL_IN8(__PVT__icache_axi_rvalid_i,0,0);
        VL_OUT8(__PVT__icache_axi_rready_o,0,0);
        VL_IN8(__PVT__icache_axi_rresp_i,1,0);
        VL_IN8(__PVT__icache_axi_rid_i,3,0);
        VL_IN8(__PVT__icache_axi_rlast_i,0,0);
        CData/*0:0*/ __PVT__reg_write_id;
        CData/*0:0*/ __PVT__mem_write_id;
        CData/*0:0*/ __PVT__mem_to_reg_id;
        CData/*0:0*/ __PVT__branch_id;
        CData/*0:0*/ __PVT__alu_src_id;
        CData/*0:0*/ __PVT__jump_id;
        CData/*0:0*/ __PVT__lui_id;
        CData/*0:0*/ __PVT__auipc_id;
        CData/*0:0*/ __PVT__jal_id;
        CData/*0:0*/ __PVT__r_type_id;
    };
    struct {
        CData/*1:0*/ __PVT__alu_op_id;
        CData/*0:0*/ __PVT__sys_inst_id;
        CData/*0:0*/ __PVT__is_atomic_id;
        CData/*0:0*/ __PVT__illegal_inst_id;
        CData/*0:0*/ __PVT__is_montgomery_id;
        CData/*0:0*/ __PVT__is_word_id;
        CData/*0:0*/ __PVT__reg_write_exe;
        CData/*2:0*/ __PVT__forward_rd1_id;
        CData/*2:0*/ __PVT__forward_rd2_id;
        CData/*1:0*/ __PVT__forward_rd1_exe;
        CData/*1:0*/ __PVT__forward_rd2_exe;
        CData/*0:0*/ __PVT__if_id_reg_clr;
        CData/*0:0*/ __PVT__id_exe_reg_clr;
        CData/*0:0*/ __PVT__exe_mem_reg_clr;
        CData/*0:0*/ __PVT__mem_wb_reg_clr;
        CData/*0:0*/ __PVT__id_exe_reg_en;
        CData/*0:0*/ __PVT__exe_mem_reg_en;
        CData/*0:0*/ __PVT__mem_wb_reg_en;
        CData/*0:0*/ __PVT__dbg_ret;
        CData/*0:0*/ __PVT__dont_trap;
        CData/*0:0*/ __Vcellinp__data_path_inst__external_irq;
        CData/*0:0*/ __PVT__icache_use_vipt;
        CData/*0:0*/ __PVT__icache_req;
        CData/*0:0*/ __PVT__icache_stall;
        CData/*0:0*/ __PVT__imem_addr2_ff;
        CData/*1:0*/ __PVT__ic_state_q;
        CData/*1:0*/ __PVT__ic_state_d;
        CData/*0:0*/ __PVT__redirect_pending_q;
        CData/*0:0*/ __PVT__redirect_active;
        CData/*0:0*/ __Vcellinp__u_icache__inport_rd_i;
        CData/*0:0*/ __PVT__controller_inst__DOT__exe_use_rs1_id;
        CData/*0:0*/ __PVT__controller_inst__DOT__exe_use_rs2_id;
        CData/*0:0*/ __PVT__controller_inst__DOT__branch_hazard;
        CData/*0:0*/ __PVT__controller_inst__DOT__mul_hazard;
        CData/*0:0*/ __PVT__controller_inst__DOT__div_hazard;
        CData/*0:0*/ __PVT__controller_inst__DOT__div_conflict;
        CData/*0:0*/ __PVT__controller_inst__DOT__misc_mem_id;
        CData/*0:0*/ __PVT__controller_inst__DOT__load_hazard_id;
        CData/*0:0*/ __PVT__controller_inst__DOT__branch_controller_inst__DOT__comp_result;
        CData/*0:0*/ __PVT__controller_inst__DOT__pipeline_controller_inst__DOT__redirect_override;
        CData/*0:0*/ __PVT__controller_inst__DOT__pipeline_controller_inst__DOT__load_hazard_;
        CData/*0:0*/ controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h6a865139__0;
        CData/*0:0*/ controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h6ad72675__0;
        CData/*0:0*/ controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h2405a766__0;
        CData/*2:0*/ __PVT__u_core_dbg_fsm__DOT__debug_cause;
        CData/*1:0*/ __PVT__u_core_dbg_fsm__DOT__pstate;
        CData/*1:0*/ __PVT__u_core_dbg_fsm__DOT__nstate;
        CData/*0:0*/ __PVT__u_core_dbg_fsm__DOT__core_running_o_ff;
        VL_IN16(__PVT__dbg_ar_ad,15,0);
        SData/*9:0*/ controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl;
        VL_IN(__PVT__inst,31,0);
        VL_OUT(__PVT__dcache_axi_awaddr_o,31,0);
        VL_OUT(__PVT__dcache_axi_araddr_o,31,0);
        VL_OUT(__PVT__icache_axi_araddr_o,31,0);
        IData/*31:0*/ __PVT__inst_if;
        IData/*31:0*/ __PVT__icache_inst;
        IData/*31:0*/ __PVT__outstanding_addr_q;
        IData/*31:0*/ __PVT__inst_if_hold;
        VL_OUT64(__PVT__mem_addr_mem,63,0);
        VL_OUT64(__PVT__mem_wdata_mem,63,0);
        VL_IN64(__PVT__mem_rdata_mem,63,0);
        VL_OUT64(__PVT__current_pc,63,0);
        VL_OUT64(__PVT__dbg_ar_di,63,0);
        VL_IN64(__PVT__dbg_ar_do,63,0);
    };
    struct {
        VL_OUT64(__PVT__dcache_axi_wdata_o,63,0);
        VL_IN64(__PVT__dcache_axi_rdata_i,63,0);
        VL_IN64(__PVT__icache_axi_rdata_i,63,0);
        QData/*63:0*/ __PVT__u_core_dbg_fsm__DOT__dpc;
        QData/*63:0*/ __PVT__u_core_dbg_fsm__DOT__dcsr;
    };

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_rv64imac_top__Pz1_D1000_I4000(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_rv64imac_top__Pz1_D1000_I4000();
    VL_UNCOPYABLE(Vtb_top_rv64imac_top__Pz1_D1000_I4000);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
