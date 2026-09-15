import riscv_types::*;

// ---- ILA_UNCSTORE debug attribute (moved here 2026-09-03: it was declared
// AFTER its first use, which is illegal for a preprocessor `define) ----
`ifdef ILA_UNCSTORE
 `define UCDBG (* mark_debug = "true" *)   // 2026-09-03: was EMPTY -> the 7 UC
                                            // signals were NEVER marked; the ILA
                                            // could not see why a store never fires.
`else
 `define UCDBG
`endif

module data_path import cvw::*; #(

    parameter cvw_t P,
    parameter DMEM_DEPTH = 1024, 
    parameter IMEM_DEPTH = 1024,
    parameter ROB_DEPTH = 32
)(
    input logic clk,
`ifdef DBG_CSR_READ
    input  logic [11:0] dbg_csr_addr_i,      // DM abstract-access CSR number (2026-09-07)
    output logic [63:0] dbg_csr_rdata_o,     // instrument CSRs readable over JTAG
`endif
    input logic reset_n,

    // outputs to controller 
    output logic [6:0] opcode_id,
    // additional signal has been added 
    output logic [6:0] fun7_exe,
    output logic [2:0] fun3_exe, fun3_mem,
    output logic zero_mem,
    output logic [1:0] alu_op_exe,
    output logic jump_mem, 
    output logic branch_mem,

    // control signals from the controller 
    input logic reg_write_id, 
    input logic mem_write_id, 
    input logic mem_to_reg_id, 
    input logic branch_id, 
    input logic alu_src_id,
    input logic jump_id, 
    input logic lui_id,
    input logic auipc_id, 
    input logic is_word_id,
    input logic jal_id,
    input logic r_type_id,
    input logic [1:0] alu_op_id,
    input logic sys_inst_id,
    input logic is_atomic_id,
    input logic illegal_inst_id,
    input logic is_montgomery_id,

    // modified
    input logic [9:0] alu_ctrl_exe,
    // additional signal has been added for AES
    input logic pc_sel_mem,


    // forwarding unit stuff
    output wire [4:0] rs1_id,
    output wire [4:0] rs2_id,
    output wire [4:0] rs1_exe,
    output wire [4:0] rs2_exe,
    output wire [4:0] rs2_mem,
    output wire [4:0] rd_mem,
    output wire [4:0] rd_wb,
    output wire [4:0] commit_rd,
    output wire commit_reg,
    output wire [4:0] mul_rd_wb,
    output wire reg_write_mem,
    output wire reg_write_wb,

    input  wire [2:0] forward_rd1_id,
    input  wire [2:0] forward_rd2_id,
    input  wire [1:0] forward_rd1_exe,
    input  wire [1:0] forward_rd2_exe,
    input  wire forward_rd2_mem,


    // hazard handler data required from the data path
    output  wire mem_to_reg_exe,
    output  wire mem_to_reg_pipl_mem,  // pipelined mem_to_reg from exe_mem register (stable for forwarding)
    output  wire [4:0] rd_exe,
    output  wire [4:0] mul_rd_stage2, mul_rd_stage3, mul_rd_stage4, mul_rd,
    output  wire       load_hazard,


    // signals to control the flow of the pipeline
    input logic if_id_reg_clr, 
    input logic id_exe_reg_clr,
    input logic exe_mem_reg_clr,
    input logic mem_wb_reg_clr,

    input logic if_id_reg_en, 
    input logic id_exe_reg_en,
    input logic exe_mem_reg_en,
    input logic mem_wb_reg_en,
    input logic pc_reg_en,


    // memory bus (addr, data was changed to 64 bits!)
    output logic [63:0] mem_addr_mem_o,  // TODO
    output logic [63:0] mem_wdata_mem_o, // TODO
    output logic [2:0] mem_op_mem_o,  // TODO
    input logic [63:0] mem_rdata_mem, 
    output logic mem_write_mem_o,     // TODO
    output logic mem_to_reg_mem,
    output logic [7:0] mem_wsel_mem,
    input logic mem_ack_mem,
    input logic mem_err_mem,




    // to pipeline controller from memory bus
    output logic lsu_stall,
    output logic atomic_unit_stall,
    output logic is_atomic_mem,
    output logic is_mul_exe,
    output logic div_busy,
    output logic div_ready, 
    output logic mul_ready,
    output logic inst_valid_mem,
    output logic is_div_exe,
    output logic [4:0] div_rd,
    input logic  flush_div,
    output logic mul_busy,

    // inst mem access (pc was changed to 64 bits!)
    output logic [63:0] current_pc_if,
    input logic [31:0] inst_if,
`ifdef L2_GIVEUP_FAULT
    // FIX #1b (2026-06-27): icache refill give-up / AXI bus-error on the delivered
    // fetch (inport_error_o was unconnected). Routed into the instruction-access-
    // fault so a give-up (zeroed/stale instruction, 45.png) faults cleanly instead
    // of derailing on corrupt opcode. Bound via .* from rv64imac_top.
    input logic        icache_fetch_err_i,
`endif

    // timer interrupt from the clint
    input logic timer_irq,
    input logic [63:0] mtime_i,   // CLINT mtime for the time CSR (rdtime)
    input logic m_external_irq,
    input logic s_external_irq,
    input logic msip_out,

    output logic trap,
    output logic trap_ret_mem,
    output logic sfencevmaM,
`ifdef SATP_WRITE_REFETCH
    output logic satp_wr_mem,      // CSR op on satp in MEM: treated as a fetch barrier (refetch pc+4)
`endif
    output logic fenceiM,
`ifdef FENCEI_ICACHE_POSTDRAIN
    output logic fencei_icache_reinval,  // I$ invalidate on the fence.i drain's last stalled cycle
`endif

    output logic [63:0] next_pc_if1,        // (pc was changed to 64 bits!)
    output logic        ebreak_inst_mem,

    input  logic        core_halted,
    input  logic        dbg_ar_en,
    input  logic        dbg_ar_wr,
    input  logic [15:0] dbg_ar_ad,
    // do, gpr_rdata, csr_result all changed to 64 bits!
    input  logic [63:0] dbg_ar_do,

    output logic [63:0] dbg_gpr_rdata,
    output logic [63:0] dbg_csr_result,


    output logic inst_valid_wb,
    // pcs changed to 64 bits!
    output logic [63:0] cinst_pc,
        input  logic [63:0] dpc,
        input  logic dbg_ret,
        input  logic dont_trap,
        input  logic core_running,
    output logic is_montgomery_exe,
    output logic rob_stall_id,
    output logic mem_to_reg_wb,
    output logic is_atomic_wb,
    output logic rst_rs1_valid,
    output logic rst_rs2_valid,

    // ROB ID signals for WB forwarding guard (needed by forwarding unit)
    output logic [4:0] rs1_rob_id,
    output logic [4:0] rs2_rob_id,
    output logic [4:0] rob_id_wb,

    // PORTS FOR I-CACHE CONTROL
    output logic [63:0] SATP_REGW_o,          // Expose SATP
    output logic [1:0]  current_priv_mode_o,  // Expose Privilege Level
    output logic        ITLBMissF_o,          // Expose ITLB Miss status
    output logic        hptw_stall_o,         // Expose Page Walker Stall

    // --------------------------------------------------------
    // D-CACHE AXI MASTER INTERFACE (exposed to SoC level)
    // --------------------------------------------------------
    // AXI Write Address Channel
    output logic         dcache_axi_awvalid_o,
    input  logic         dcache_axi_awready_i,
    output logic [31:0]  dcache_axi_awaddr_o,
    output logic [3:0]   dcache_axi_awid_o,
    output logic [7:0]   dcache_axi_awlen_o,
    output logic [1:0]   dcache_axi_awburst_o,
    // AXI Write Data Channel
    output logic         dcache_axi_wvalid_o,
    input  logic         dcache_axi_wready_i,
    output logic [63:0]  dcache_axi_wdata_o,
    output logic [7:0]   dcache_axi_wstrb_o,
    output logic         dcache_axi_wlast_o,
    // AXI Write Response Channel
    input  logic         dcache_axi_bvalid_i,
    output logic         dcache_axi_bready_o,
    input  logic [1:0]   dcache_axi_bresp_i,
    input  logic [3:0]   dcache_axi_bid_i,
    // AXI Read Address Channel
    output logic         dcache_axi_arvalid_o,
    input  logic         dcache_axi_arready_i,
    output logic [31:0]  dcache_axi_araddr_o,
    output logic [3:0]   dcache_axi_arid_o,
    output logic [7:0]   dcache_axi_arlen_o,
    output logic [1:0]   dcache_axi_arburst_o,
    // AXI Read Data Channel
    input  logic         dcache_axi_rvalid_i,
    output logic         dcache_axi_rready_o,
    input  logic [63:0]  dcache_axi_rdata_i,
    input  logic [1:0]   dcache_axi_rresp_i,
    input  logic [3:0]   dcache_axi_rid_i,
    input  logic         dcache_axi_rlast_i,

    // --------------------------------------------------------
    // UNCACHED AXI MASTER INTERFACE (for peripheral bypassing D-cache)
    // --------------------------------------------------------
    // AXI Write Address Channel
    output logic         uncached_axi_awvalid_o,
    input  logic         uncached_axi_awready_i,
    output logic [31:0]  uncached_axi_awaddr_o,
    output logic [3:0]   uncached_axi_awid_o,
    output logic [7:0]   uncached_axi_awlen_o,
    output logic [1:0]   uncached_axi_awburst_o,
`ifdef UC_AXSIZE_REAL
    output logic [2:0]   uncached_axi_awsize_o, // AUDIT-FIX MP4
`endif
    // AXI Write Data Channel
    output logic         uncached_axi_wvalid_o,
    input  logic         uncached_axi_wready_i,
    output logic [63:0]  uncached_axi_wdata_o,
    output logic [7:0]   uncached_axi_wstrb_o,
    output logic         uncached_axi_wlast_o,
    // AXI Write Response Channel
    input  logic         uncached_axi_bvalid_i,
    output logic         uncached_axi_bready_o,
    input  logic [1:0]   uncached_axi_bresp_i,
    input  logic [3:0]   uncached_axi_bid_i,
    // AXI Read Address Channel
    output logic         uncached_axi_arvalid_o,
    input  logic         uncached_axi_arready_i,
    output logic [31:0]  uncached_axi_araddr_o,
    output logic [3:0]   uncached_axi_arid_o,
    output logic [7:0]   uncached_axi_arlen_o,
    output logic [1:0]   uncached_axi_arburst_o,
`ifdef UC_AXSIZE_REAL
    output logic [2:0]   uncached_axi_arsize_o, // AUDIT-FIX MP4
`endif
    // AXI Read Data Channel
    input  logic         uncached_axi_rvalid_i,
    output logic         uncached_axi_rready_o,
    input  logic [63:0]  uncached_axi_rdata_i,
    input  logic [1:0]   uncached_axi_rresp_i,
    input  logic [3:0]   uncached_axi_rid_i,
    input  logic         uncached_axi_rlast_i

`ifdef HPTWPROBE
    // ===================================================================
    // HPTWPROBE (2026-06-16): raw DTLB-fill / HPTW / handshake nets exposed
    // to soc_top for FF-based shadow capture of the sv39 DTLB-fill/re-lookup
    // LIVELOCK. All core_clk domain. Capture FFs + counters + DM window live
    // in soc_top (mirrors the ICACHE_CAP pattern). Pure observation.
    // ===================================================================
    // -- TLB / fill (priority 1)
    ,output logic        dbg_hp_dtlbmiss      // DTLBMissM (D-side TLB miss → walk request)
    ,output logic        dbg_hp_itlbmiss      // ITLBMissF (I-side TLB miss)
    ,output logic        dbg_hp_dtlbwrite     // DTLBWriteM (D-TLB fill write-enable, esp. at LEAF)
    ,output logic        dbg_hp_itlbwrite     // ITLBWriteF (I-TLB fill write-enable)
    ,output logic [63:0] dbg_hp_lsva          // mem_addr_mem_virt (current D lookup VA)
    ,output logic [63:0] dbg_hp_pte           // PTE captured by the walker (leaf at LEAF)
    ,output logic [1:0]  dbg_hp_pagetype      // PageType (00=4K,01=2M,10=1G)
    // -- HPTW (priority 2)
    ,output logic [3:0]  dbg_hp_wstate        // WalkerState (raw 4-bit FSM)
    ,output logic        dbg_hp_selhptw       // sel_hptw (HPTW owns the bus)
    ,output logic        dbg_hp_dtlbwalk      // DTLBWalk (1=this walk is D-side)
    ,output logic [1:0]  dbg_hp_hptwrw        // HPTWRW {rd,wr} the walker issues
    // -- HPTW↔dcache handshake (priority 3)
    ,output logic        dbg_hp_rd_gated      // dcache_rd_gated
    ,output logic [7:0]  dbg_hp_wr_gated      // dcache_wr_gated
    ,output logic        dbg_hp_cpu_accept    // dcache_cpu_accept_o
    ,output logic        dbg_hp_dcache_ack    // dcache_ack_o
    ,output logic        dbg_hp_rd_accepted   // hptw_rd_accepted_q
    ,output logic        dbg_hp_own_ack       // hptw_own_ack
    ,output logic        dbg_hp_bus_stall     // hptw_bus_stall_input (DCacheBusStallM into HPTW)
`endif

`ifdef STWCAP
    // STWCAP (2026-06-16): pass-through of the D-cache data-RAM write-port taps
    // from dcache_inst (l2_cache → l2_cache_core_vipt) up to soc_top, where the
    // last-2-write + counter shadow capture lives. Pure observation, no logic.
    ,output logic        dbg_dw_we
    ,output logic [31:0] dbg_dw_strb
    ,output logic [15:0] dbg_dw_addr
    ,output logic [ 3:0] dbg_dw_state
    ,output logic [ 1:0] dbg_dw_lane
    ,output logic [63:0] dbg_dw_data
`endif

`ifdef AMOCAP
    // AMOCAP (2026-06-23, TEMPORARY — PROD14 Candidate #1): pass-through of the AMO
    // RMW datapath taps from lsu_inst up to soc_top (bound via .*). Pure observation.
    ,output logic [63:0] dbg_amo_rdata_latched
    ,output logic [63:0] dbg_amo_rdata_settled
    ,output logic        dbg_amo_compute_en
    ,output logic        dbg_amo_compute_en_dly
    ,output logic        dbg_amo_load_issue
    ,output logic        dbg_amo_store_issue
    ,output logic        dbg_amo_unit_done
    ,output logic [63:0] dbg_amo_wdata
    ,output logic [63:0] dbg_amo_result
    ,output logic [63:0] dbg_amo_addr
    ,output logic [ 4:0] dbg_amo_op
    ,output logic [ 2:0] dbg_amo_funct3
    ,output logic        dbg_amo_is_word
`endif

`ifdef L2LKDBG
    // L2LKDBG (2026-06-21): pass-through of the STATE_LOOKUP accept/escape taps from
    // dcache_inst (l2_cache -> l2_cache_core_vipt) up to soc_top (bound via .*).
    // Pure observation, no logic. See l2_cache_core_vipt.sv for the [10:0] bit map.
    ,output logic [10:0] dbg_lk
`endif

`ifdef UCPROBE
    // UCPROBE (2026-06-21): uncached-MMIO (UC FSM) AXI-handshake + stall/control +
    // address/data observation taps for the SILICON PLIC-read-freeze ILA SET. These
    // are pure combinational/registered views of EXISTING data_path nets (the UC FSM
    // state, the uncached_axi_* handshake, the MEM-stage stall/control signals, the
    // access address/data). NO logic change; macro-off byte-identical. Driven out to
    // soc_top (bound via .*) where the keep-alive sink + mark_debug live. The ILA
    // insert scripts (insert_ila_plic{1,2,3}.tcl) each select a <=16-bit subset.
    // Bit-level meaning is documented in ucprobe_mark_debug.xdc.
    // --- (A) Bitstream-1: uncached AXI handshake (issued-but-not-returned?) ---
    ,output logic [2:0]  dbg_uc_state      // uc_state_q (0=IDLE 1=AR_WAIT 2=R_WAIT 3=AW_WAIT 4=W_WAIT 5=B_WAIT)
    ,output logic        dbg_uc_arvalid    // uncached_axi_arvalid_o
    ,output logic        dbg_uc_arready    // uncached_axi_arready_i
    ,output logic        dbg_uc_rvalid     // uncached_axi_rvalid_i
    ,output logic        dbg_uc_rready     // uncached_axi_rready_o
    ,output logic [1:0]  dbg_uc_rresp      // uncached_axi_rresp_i
    ,output logic        dbg_uc_ack        // uc_ack_q
    ,output logic        dbg_uc_stall      // uncached_stall
    ,output logic [5:0]  dbg_uc_araddr     // uncached_axi_araddr_o[7:2] (low addr -> confirm 0x..2080)
    ,output logic        dbg_uc_awvalid    // uncached_axi_awvalid_o (write-path context)
    ,output logic        dbg_uc_bvalid     // uncached_axi_bvalid_i (write-resp context)
    // --- (B) Bitstream-2: stall unit + control + PC ---
    ,output logic        dbg_uc_atomic_stall // atomic_unit_stall
    ,output logic        dbg_uc_lsu_stall    // lsu_stall
    ,output logic        dbg_uc_selhptw      // sel_hptw
    ,output logic        dbg_uc_dtlbmiss     // DTLBMissM
    ,output logic        dbg_uc_memread      // core_mem_read
    ,output logic        dbg_uc_memwrite     // mem_write_mem
    ,output logic        dbg_uc_commit_reg   // commit_reg (retire)
    ,output logic        dbg_uc_wbregen      // mem_wb_reg_en (pipeline advance)
    ,output logic [6:0]  dbg_uc_pcmem        // current_pc_mem[6:0] (wedged-instr ID)
    // --- (C) Bitstream-3: data + ack + addr ---
    ,output logic [15:0] dbg_uc_memaddr      // mem_addr_mem[15:0] (the access addr executed)
    ,output logic [15:0] dbg_uc_rdata        // uc_rdata_q[15:0] (captured read data, if any)
    ,output logic        dbg_uc_dcache_ack   // dcache_ack_o (cache-side ack)
`endif

`ifdef UCPDBG
    // UCPDBG (2026-06-21): the FULL uncached-MMIO READ handshake packed into ONE 16-bit
    // bus, threaded data_path -> rv64imac_top -> soc_top (bound via .*) and mark_debug'd
    // as a SINGLE BUS at soc_top. This replaces the prior loose UCPROBE per-net taps that
    // synth OPTIMIZED AWAY (the loose dbg_uc_* aliases collapsed into an XOR sink; ALL 8
    // plic1 probes skipped -> 1 junk capture bit). A packed-bus output port survives synth
    // (proven by the freeze2 dbg_lk[10:0] tap). Pure observation; macro-off byte-identical.
    // Bit map (UCP4 REPACK 2026-06-21, decodes the silicon DTLB-multimatch ILA CSV) — DTLB
    // CAM-INTERNAL MATCH STATE FIRST (settles H1 multi-match OR-merge vs H2 single-wrong-PPN):
    //   [3:0]   = dbg_tlb_nmatch          (DTLB Matches popcount sat@15: >=2=H1, ==1=H2, ==0=miss)
    //   [5:4]   = dbg_tlb_hitpagetype     (HitPageType: 00=kilopage; >0 => superpage merge)
    //   [13:6]  = mem_addr_mem[31:24]     (PA region byte: 0x80-0x87=DDR[wrong], 0x21=PLIC[ok])
    //   [14]    = DTLBMissM               (DTLB miss; confirm TLB hit =0)
    //   [15]    = is_dcacheable           (PMA cacheability; confirm =1)
    ,output logic [15:0] dbg_ucp
`endif

`ifdef DIAG_MEM
    // DIAG_MEM (2026-06-19): pass-through of the L2 data-RAM STORAGE + READ-OUT taps
    // from dcache_inst (l2_cache -> l2_cache_core_vipt) up to soc_top (bound via .*).
    // Pure observation; distinguishes (M storage) vs (R read-out) vs (W write) of the
    // silicon high-word drop. See DIAGMEM_ILA_2026_06_19.md.
    ,output logic [63:0] dbg_m_rdata          // combinational read doubleword (data_r); tiles = [15:0]/[31:16]/[47:32]/[63:48]
    ,output logic [63:0] dbg_m_data_rd        // registered return the core consumes (inport_data_rd_o)
    ,output logic [63:0] dbg_m_wdata          // value written into the data RAM (refill/store lane)
    ,output logic [13:0] dbg_m_raddr          // BRAM read index (data_addr_x_r)
    ,output logic [13:0] dbg_m_waddr          // BRAM write index (data_addr_m_r)
    ,output logic [ 7:0] dbg_m_wbe            // per-byte write enable of the active lane
    ,output logic        dbg_m_re             // read active this cycle
    ,output logic        dbg_m_we             // write active this cycle
    ,output logic        dbg_m_ack            // external inport_ack_o
    ,output logic        dbg_m_rd_rowtrans    // read row != prev read row (tile-skew trigger)
    ,output logic [ 3:0] dbg_m_data_rd_hi     // registered-return hi nibble {[63],[48],[40],[32]}
    ,output logic        dbg_m_rd_drop        // PRIMARY: read && data_rd[63:32]==0 && data_rd[31]==1
    ,output logic        dbg_m_rd_rowtrans_drop // rd_drop && rowtrans
    ,output logic [ 3:0] dbg_m_wayhit         // one-hot way-select {tag3,tag2,tag1,tag0}_hit_m_w (wrong-WAY disambiguation)
`endif

`ifdef DIAG_CONSUME
    // DIAG_CONSUME (2026-06-19): CYCLE-ALIGNED 4-stage consume-path high-word-drop
    // localiser. The 64-bit load value flows: data_r (L2 way+word mux, cyc T) ->
    // inport_data_rd_o (LDRET_ACKLATCH +1, T+1) -> lsu_rob_data_o (LSU comb, T+1) ->
    // rob.rd_data (ROB capture +1, T+2). These taps register each stage so all FOUR
    // values for ONE load land in the SAME ILA sample (stage1 delayed +2, stage2 +1,
    // stage3 +1, stage4 +0), then compute per-boundary high-word transition-drop flags
    // that fire ONLY where bits[63:32] go non-zero -> zero. 0 in zero-delay sim; a 1 on
    // silicon unambiguously names the dropping boundary. See DIAG_CONSUME_ILA_2026_06_19.md.
    ,output logic [63:0] dbg_c_s1_data_r      // STAGE 1 aligned: data_r (L2 way+word mux out)
    ,output logic [63:0] dbg_c_s2_inport      // STAGE 2 aligned: inport_data_rd_o (LDRET return)
    ,output logic [63:0] dbg_c_s3_lsu         // STAGE 3 aligned: lsu_rob_data_o (LSU into ROB)
    ,output logic [63:0] dbg_c_s4_rob         // STAGE 4 aligned: rob.rd_data (faithful ROB-capture model)
    ,output logic        dbg_c_drop_ldret     // BOUNDARY 1->2: s1[63:32]!=0 && s2[63:32]==0
    ,output logic        dbg_c_drop_lsu       // BOUNDARY 2->3: s2[63:32]!=0 && s3[63:32]==0
    ,output logic        dbg_c_drop_rob       // BOUNDARY 3->4: s3[63:32]!=0 && s4[63:32]==0
    ,output logic        dbg_c_any_drop       // PRIMARY TRIGGER: OR of the three boundary drops
    ,output logic [3:0]  dbg_c_s1_hi          // stage1 hi nibble {[63],[48],[40],[32]}
    ,output logic [3:0]  dbg_c_s2_hi          // stage2 hi nibble
    ,output logic [3:0]  dbg_c_s3_hi          // stage3 hi nibble
    ,output logic [3:0]  dbg_c_s4_hi          // stage4 hi nibble
    ,output logic [4:0]  dbg_c_lsu_rob_id     // the completing load's ROB id (aligned to s3/s4)
    ,output logic        dbg_c_lsu_complete   // load/AMO completion strobe (aligned to s3)
    ,output logic [15:0] dbg_c_s4_lo          // low 16 bits of stage4 (value sanity-match)
`endif

`ifdef RFLPROBE
    // RFLPROBE (2026-06-18): pass-through of the L2-outport REFILL/READ-path taps
    // from dcache_outport_inst up to soc_top (bound via .*). Pure observation.
    ,output logic [31:0] dbg_rf_araddr
    ,output logic        dbg_rf_arvalid
    ,output logic        dbg_rf_arready
    ,output logic        dbg_rf_rvalid
    ,output logic        dbg_rf_rready
    ,output logic        dbg_rf_rlast
    ,output logic [ 1:0] dbg_rf_rresp
    ,output logic        dbg_rf_read_active
    ,output logic [ 1:0] dbg_rf_read_beat
    ,output logic        dbg_rf_read_done
    ,output logic        dbg_rf_read_error
    ,output logic        dbg_rf_read_block
    ,output logic        dbg_rf_req_valid
    ,output logic        dbg_rf_req_rd
    ,output logic        dbg_rf_req_accept
    ,output logic        dbg_rf_wr_active
    ,output logic        dbg_rf_wr_pending
    ,output logic [13:0] dbg_rf_wdog
    ,output logic        dbg_rf_retry
    ,output logic [ 3:0] dbg_rf_retry_cnt
    ,output logic        dbg_rf_giveup
`endif

`ifdef COREPROBE
    // ===================================================================
    // COREPROBE (2026-06-18): raw CORE-PIPELINE / FETCH / TRAP nets exposed to
    // soc_top for the create_linear core-wedge ILA. The L2 D-outport is IDLE at
    // the hang (no pending refill) — so the core is wedged with no data-memory
    // transaction. These taps read off WHERE the core PC is stuck and WHY (stall
    // reasons, pipeline occupancy, retire/trap activity). All core_clk domain,
    // pure observation (driven by `assign` below). Bound .* up through
    // rv64imac_top -> soc_top, mark_debug'd via core_mark_debug.xdc.
    // ===================================================================
    // -- WHERE: fetch PC + pipeline-stage occupancy (ESSENTIAL)
    ,output logic [63:0] dbg_c_pc_if          // current_pc_if (the fetch PC)
    ,output logic        dbg_c_iv_if2         // inst_valid_if2
    ,output logic        dbg_c_iv_id          // inst_valid_id
    ,output logic        dbg_c_iv_exe         // inst_valid_exe
    ,output logic        dbg_c_iv_mem         // inst_valid_mem
    ,output logic        dbg_c_iv_wb          // inst_valid_wb
    // -- WHY (stalls)
    ,output logic        dbg_c_rob_stall      // rob_stall (ROB full)
    ,output logic        dbg_c_rob_stall_id   // rob_stall_id
    ,output logic        dbg_c_rob_empty      // rob_empty
    ,output logic        dbg_c_lsu_stall      // lsu_stall
    ,output logic        dbg_c_atomic_stall   // atomic_unit_stall
    ,output logic        dbg_c_flush_div      // flush_div
    // -- TRAP / retire (is it redirecting/trapping at commit?)
    ,output logic        dbg_c_commit_reg     // commit_reg (a reg-write retired)
    ,output logic        dbg_c_commit_store   // commit_store (a store retired)
    ,output logic        dbg_c_cmt_exc        // commit_exception
    ,output logic [5:0]  dbg_c_cmt_exc_code   // commit_exception_code
    ,output logic        dbg_c_cmt_pc_sel     // commit_pc_select
    ,output logic        dbg_c_cmt_mret       // commit_trap_mret
    ,output logic        dbg_c_cmt_sret       // commit_trap_sret
    ,output logic        dbg_c_exc_inflight   // exception_inflight (sticky latch)
    // -- ROB pointers (full/empty/stuck)
    ,output logic [3:0]  dbg_c_rob_head       // rob_head
    ,output logic [3:0]  dbg_c_next_rob_id    // next_rob_id
    ,output logic [4:0]  dbg_c_rob_n          // rob_n (occupancy)
    // -- HIGH VALUE: 64-bit PC flow at retire
    ,output logic [63:0] dbg_c_cmt_exc_pc     // commit_exception_pc (faulting PC)
    ,output logic [63:0] dbg_c_cmt_next_pc    // commit_next_pc (retire PC flow)
`endif

`ifdef HIWORDPROBE
    // HIWORDPROBE (2026-06-19): direct observation of the deterministic high-word
    // drop (a value that SHOULD sign-extend to 0xffffffff comes out 0x00000000)
    // during Linux boot. Taps the three points where a 64-bit value is produced /
    // returned / retired, plus the store data, plus a HARDWARE-COMPUTED drop-detect
    // (high32==0 && low32[31]==1) for each so the ILA can trigger on ONE bit (the
    // LUT budget is tight — see HIWORD_ILA_2026_06_19.md). Pass-through to
    // rv64imac_top -> soc_top; mark_debug'd via hiword_mark_debug.xdc.
    //
    // (1) WRITEBACK / RETIRE port (regfile write port = the architectural result)
    ,output logic [63:0] dbg_w_wb_data        // commit_data (value written to regfile)
    ,output logic [4:0]  dbg_w_wb_rd          // commit_rd
    ,output logic        dbg_w_wb_valid
`ifdef CT_TRIG_NONCANON
    ,output logic        dbg_ct_trig_noncanon
`endif       // commit_reg (a reg-write retired)
    ,output logic [63:0] dbg_w_wb_pc          // commit_pc (PC of the retiring instr)
    ,output logic        dbg_w_wb_drop        // high32==0 && low32[31]==1 on commit_data, qualified by commit_reg
    // (2) EXE / ALU result (catches a *w sign-ext producer: sext.w/addiw/addw/sllw/subw)
    ,output logic [63:0] dbg_w_exe_res        // result_exe (EXE-stage ALU/result)
    ,output logic        dbg_w_exe_isword     // is_word_exe (the *w marker)
    ,output logic [2:0]  dbg_w_exe_fun3       // fun3_exe
    ,output logic        dbg_w_exe_drop       // high32==0 && low32[31]==1 on result_exe
    // (3) LOAD-RETURN data into the core (post-cache mux, and post-LSU aligner)
    ,output logic [63:0] dbg_w_ld_cache       // mem_rdata_mem_cache (raw cache/uncached read data)
    ,output logic [63:0] dbg_w_ld_rob         // lsu_rob_data_mem (post-aligner load result into ROB)
    ,output logic [2:0]  dbg_w_ld_fun3        // fun3_mem (load funct3 — 011=ld,010=lw,110=lwu)
    ,output logic        dbg_w_ld_drop        // high32==0 && low32[31]==1 on lsu_rob_data_mem
`ifdef CT_MULTISRC
    // --- multi-stage flight recorder taps (2026-08-01, complete-path capture) ---
    ,output logic        dbg_w_ld_valid       // C/E valid: lsu_rob_complete_mem (load completes into ROB)
`ifdef LDROBID_TAP
    ,output logic [4:0]  dbg_w_ld_robid       // rob_id carried WITH the completion
    ,output logic [4:0]  dbg_w_rob_head       // current ROB head index
`endif
    ,output logic [63:0] dbg_w_ld_pc          // current_pc_mem (load PC)
    ,output logic [63:0] dbg_w_ld_addr        // mem_addr_mem (load effective addr / PA)
    ,output logic [4:0]  dbg_w_ld_rd          // rd_mem (load dest reg)
    ,output logic [255:0] dbg_w_bridge_data   // B: cache_mem_out_read_data (256b refill line into cache)
    ,output logic [31:0] dbg_w_bridge_addr    // B: cache_mem_out_addr (line base)
    ,output logic        dbg_w_bridge_valid   // B valid: read-done (cache_mem_out_ack & cache_mem_out_rd)
    ,output logic [63:0] dbg_w_fwd1_data      // F: reg_rdata1_id (forwarding-mux output, operand 1)
    // ⭐ DATAPATH-CHAIN TAPS (2026-08-02, DEBUG-ONLY — TEMPORARY_FPGA_CHANGES.md).
    // Trace ONE value through EVERY stage, all keyed by the instruction PC so the join is
    // exact (no adjacency guessing, immune to recorder drops):
    //   regfile read -> forwarding mux -> ID/EX pipeline reg -> ALU input -> ALU output -> commit
    ,output logic [63:0] dbg_w_rf1_data       // stage1: RAW register-file read port 1
    ,output logic [63:0] dbg_w_x1_data        // stage3: operand 1 AFTER the ID/EX pipeline register
    ,output logic [63:0] dbg_w_alu1_data      // stage4: ALU input operand 1
    ,output logic [63:0] dbg_w_alures         // stage5: ALU output
    ,output logic [63:0] dbg_w_exe_pc         // EXE-stage PC (join key for stages 3/4/5)
    ,output logic        dbg_w_exe_valid_t    // EXE stage carries a valid instruction
    ,output logic [63:0] dbg_w_jtgt_mem       // ⭐ BRANCH/JUMP TARGET at MEM (pc_jump_mem) --
                                              // the redirect the PC actually takes. This 64-bit
                                              // address crosses the EXE/MEM pipeline register and
                                              // NEVER becomes a register value or an instruction
                                              // word, so NOTHING checked so far could see it
                                              // corrupt. For jal/branches the golden value is
                                              // pc+imm (zero-state, from vmlinux).
    ,output logic [63:0] dbg_w_jpc_mem        // PC of the control-transfer instruction
    ,output logic        dbg_w_jtaken_mem     // redirect actually taken (pc_sel_mem)
    ,output logic [31:0] dbg_w_inst_id        // FETCHED INSTRUCTION WORD at ID (if2_id_bus_o.inst).
                                              // If the I-fetch path corrupts a word, every later
                                              // stage is internally CONSISTENT while executing the
                                              // WRONG instruction -> correct memory, correct
                                              // commits, wrong control flow. vmlinux gives the
                                              // exact expected encoding at each PC (zero-state).
    ,output logic [63:0] dbg_w_instpc_id      // the PC that word was fetched for (current_pc_id)
    ,output logic [4:0]  dbg_w_robid_id       // ROB id at ID  -- UNIQUE INSTANCE KEY. PC alone is
    ,output logic [4:0]  dbg_w_robid_exe      // ROB id at EXE -- NOT unique (loops execute a PC
                                              // thousands of times), which made every PC-keyed
                                              // cross-stage join ambiguous.
    ,output logic [63:0] dbg_w_imm_exe        // IMMEDIATE GENERATOR output at EXE (suspect:
                                              // S/B-type offsets are invisible to a commit-value
                                              // check -- a bad store/branch immediate corrupts an
                                              // ADDRESS, not a register)
    ,output logic [63:0] dbg_w_fwd_pc         // F: current_pc_id
    ,output logic [4:0]  dbg_w_fwd_rs1        // F: rs1_id
    ,output logic        dbg_w_fwd_valid      // F valid: operand-1 is being forwarded (non-regfile source)
    // --- WRITE-PATH taps (2026-08-02): core->cache->bridge->AXI store path ---
    ,output logic        dbg_w_st_valid       // W1: core_mem_write (a store in MEM)
    ,output logic [63:0] dbg_w_st_addr        // W1: mem_addr_mem (store PA, valid at MEM-issue)
`ifdef CT_MISSSRC
    // --- MISS-EVENT taps (2026-09-07 fix12): TLB/cache misses + walk starts, one record per event ---
    ,output logic        dbg_w_miss_valid
    ,output logic [9:0]  dbg_w_miss_kind      // fix14: {Dfault,Ifault,ITLBWriteF,DTLBWriteM,dtlb_walk,walk_start,walk_abort(flush&sel_hptw),L2 D-miss,ITLBMissF,DTLBMissM}
    ,output logic [63:0] dbg_w_miss_pc
    ,output logic [63:0] dbg_w_miss_addr
`endif
    ,output logic [255:0] dbg_w_wbk_data      // W2: cache_mem_out_write_data (256b writeback line)
    ,output logic [31:0] dbg_w_wbk_addr       // W2: cache_mem_out_addr (writeback line base)
    ,output logic        dbg_w_wbk_valid      // W2: cache_mem_out_wr (writeback request, data valid)
    ,output logic [63:0] dbg_w_axiw_data      // W3: cache_axi_wdata (AXI W beat)
    ,output logic [31:0] dbg_w_axiw_addr      // W3: cache_axi_awaddr
    ,output logic        dbg_w_axiw_valid     // W3: cache_axi_wvalid & cache_axi_wready (beat transfer)
`endif
    // (4) STORE data (the value being written to memory — fills the stack slot)
    ,output logic [63:0] dbg_w_st_data        // mem_wdata_frw_mem (store data into LSU)
    ,output logic        dbg_w_st_drop        // high32==0 && low32[31]==1 on mem_wdata_frw_mem
    // (5) ANY-DROP OR + the exact-value match (alternate trigger on 0x..._8278ee73)
    ,output logic        dbg_w_any_drop       // OR of wb/exe/ld/st drop bits (single trigger bit)
    ,output logic        dbg_w_val_match      // any of the 4 64-bit buses == 0x00000000_8278ee73
    ,output logic        dbg_w_lo_match       // any of the 4 buses' low32 == 0x8278ee73 (either high word)
`endif

`ifdef DIAG_HIWORD
    // ========================================================================
    // DIAG_HIWORD (2026-06-19): RIGOROUS source-side high-word-drop probes.
    // Distinct from HIWORDPROBE's heuristic high32==0&&bit31==1 drop-detect: a
    // DIAG drop flag fires ONLY when the operation MUST architecturally produce
    // an all-ones high word (a signed lw/lh/lb or a *w ALU op whose source sign
    // bit is 1) AND the captured high word is NOT all-ones. In zero-delay sim
    // this is ALWAYS 0 (the {N{bit}} replicate is always correct) -> it never
    // fires in sim, only on the silicon drop. So a 1 is UNAMBIGUOUS hardware
    // proof of a drop at that exact site. All bundles are registered ONE cycle
    // into a flop (below) before the ILA samples them and each drop flag is
    // computed from the SAME registered bits. dbg_d_* names distinguish them
    // from the dbg_w_* heuristic set. Pass-through to rv64imac_top -> soc_top;
    // mark_debug'd via diag_mark_debug.xdc. See DIAG_HIWORD_ILA_2026_06_19.md.
    //
    // SITE A — load aligner (signed lw/lh/lb post-aligner result).
    ,output logic [2:0]  dbg_d_lda_fun3       // registered fun3_mem (funct3 of the load)
    ,output logic        dbg_d_lda_signbit    // selected sign bit per fun3 (word[31]/half[15]/byte[7])
    ,output logic [3:0]  dbg_d_lda_hi         // aligner out hi bits {[63],[48],[40],[32]}
    ,output logic        dbg_d_lda_drop       // RIGOROUS: signed lw|lh|lb && signbit==1 && hiword != all-ones
    ,output logic [39:0] dbg_d_lda_pc         // load PC low 40 bits (current_pc_mem[39:0])
    ,output logic        dbg_d_lda_pc_hi      // 1 if current_pc_mem[63:32]==0xffffffff (kernel-VA sanity)
    // SITE C — ALU *w result (sext.w/addw/subw/addiw/sllw/srlw/sraw).
    ,output logic        dbg_d_aluw_signbit   // result_exe[31] (the *w low-word sign bit)
    ,output logic [3:0]  dbg_d_aluw_hi        // result_exe hi bits {[63],[48],[40],[32]}
    ,output logic        dbg_d_aluw_drop      // RIGOROUS: is_word_exe && result_exe[31]==1 && result_exe[63:32] != all-ones
    ,output logic [39:0] dbg_d_aluw_pc        // *w op PC low 40 bits (current_pc_exe[39:0])
    // SITE B — store data (heuristic, drop = data[31]==1 && data[63:32]==0).
    // DIAG #2 (2026-06-19): the heuristic Site-B probes are DROPPED to free BRAM
    // for the two new RIGOROUS bundles (imm sign-ext + rigorous sd store). The
    // heuristic store flag false-fired on a benign u32 register spill in DIAG #1,
    // so it carried no decisive information anyway. dbg_d_st_rig_* replaces it.
    // SITE D — immediate sign-extension (imm_gen, ID stage). RIGOROUS.
    ,output logic [2:0]  dbg_d_imm_fmt        // {b_type,s_type,i_signext} format marker
    ,output logic        dbg_d_imm_signbit    // inst_id[31] (the sign bit replicated to [63:32])
    ,output logic [3:0]  dbg_d_imm_hi         // imm_id hi bits {[63],[48],[40],[32]}
    ,output logic        dbg_d_imm_drop       // RIGOROUS: signed-imm I/S/B && inst[31]==1 && imm[63:32] != all-ones
    ,output logic [39:0] dbg_d_imm_pc         // decode PC low 40 bits (current_pc_id[39:0])
    // SITE E — RIGOROUS store-data path (sd only: store-to-mem hi != rs2-source hi).
    ,output logic [3:0]  dbg_d_strig_srchi    // rs2 source hi bits {[63],[48],[40],[32]}
    ,output logic [3:0]  dbg_d_strig_dsthi    // store-to-mem hi bits {[63],[48],[40],[32]}
    ,output logic        dbg_d_st_rig_drop    // RIGOROUS: sd active && store_data[63:32] != rs2_source[63:32]
    ,output logic [39:0] dbg_d_strig_pc       // store PC low 40 bits (current_pc_mem[39:0])
    // SITE F — RIGOROUS lui sign-extension (U-type, ID stage). NEW (DIAG #3).
    ,output logic        dbg_d_lui_signbit    // inst_id[31] (the bit replicated to lui[63:32])
    ,output logic [3:0]  dbg_d_lui_hi         // lui result hi bits {[63],[48],[40],[32]} (=imm_id[63],[48],[40],[32])
    ,output logic        dbg_d_lui_drop       // RIGOROUS: lui && inst_id[31]==1 && lui[63:32] != 0xFFFFFFFF
    ,output logic [39:0] dbg_d_lui_pc         // lui PC low 40 bits (current_pc_id[39:0])
    // SITE G — RIGOROUS auipc high word (U-type adder, EXE stage). NEW (DIAG #3).
    ,output logic [3:0]  dbg_d_auipc_hi       // auipc result hi bits {[63],[48],[40],[32]}
    ,output logic        dbg_d_auipc_drop     // RIGOROUS: auipc && pc[63:32]==0xFFFFFFFF && result_hi != recomputed-expected
    ,output logic [39:0] dbg_d_auipc_pc       // auipc PC low 40 bits (current_pc_exe[39:0])
    // GLOBAL trigger (RIGOROUS, SOURCE-ONLY — excludes the store propagation flag)
    ,output logic        dbg_d_rig_any        // (data ref) lda|aluw|imm|st_rig drops
    ,output logic        dbg_d_src_any        // PRIMARY TRIGGER: lda|aluw|imm|lui|auipc (NO store flag)
`endif
`ifdef NOPROG_WDOG
    // NOPROG_WDOG: exported so rv64imac_top can mask icache_stall (the 3rd freeze
    // term) when the no-progress watchdog trips. Constant-0 until it fires.
    ,output logic        noprog_release_o
`endif

// changed address and data to 64 bits!
    `ifdef tracer
        ,output logic [31:0] rvfi_insn,
        output logic [4:0]  rvfi_rs1_addr,
        output logic [4:0]  rvfi_rs2_addr,
        output logic [63:0] rvfi_rs1_rdata,
        output logic [63:0] rvfi_rs2_rdata,
        output logic [4:0]  rvfi_rd_addr,
        output logic [63:0] rvfi_rd_wdata,
        output logic [63:0] rvfi_pc_rdata,
        output logic [63:0] rvfi_pc_wdata,
        output logic [63:0] rvfi_mem_addr,
        output logic [63:0] rvfi_mem_wdata,
        output logic [63:0] rvfi_mem_rdata,
        output logic        rvfi_valid
    `endif
    );
        
        // 2 bits are being added for selection between SHA instructions 
        logic [4:0]  func5_exe;
        logic [4:0]  sha_sel_exe;
        logic [6:0]  opcode_exe;
        logic        no_jump;
        logic [63:0] current_pc_id;         // pc changed to 64 bits!
        logic        prv_fetch_busy;
        // hw048: ILA visibility — pipeline-stage PCs for execution tracking
        logic [31:0] inst_id, inst_exe, inst_mem;
        logic [63:0] current_pc_exe, current_pc_mem, current_pc_mem_;      // pc changed to 64 bits!
        // all regs are now 64 bits wide!
        logic [63:0] reg_rdata1_id, reg_rdata1_exe, reg_rdata1_mem;
        logic [63:0] reg_rdata2_id, reg_rdata2_exe;
        logic [63:0] reg_wdata_wb;
        // all imms are now 64 bits wide!
        logic [63:0] imm_id,imm_exe, imm_mem, imm_wb;
        // all pcs are now 64 bit wide!
        logic [63:0] pc_plus_4_if1, pc_plus_4_id, pc_plus_4_exe, pc_plus_4_mem,pc_plus_4_wb;
        logic [63:0] pc_minus_2_if1;
        logic [63:0] corrected_pc_if1, corrected_pc_if2;
        logic  fencei_l1_pulse;   // moved forward (VCS: used before declaration)
        wire  fencei_l1_busy;   // moved forward (VCS: used before declaration)
        // VCS-XZ-FIX (2026-09-09): forward-declare signals whose first USE precedes their
        // declaration (same class as hptw_pcspill below). Verilator and Vivado resolve these by
        // whole-file elaboration; VCS creates an implicit 1-bit undriven net at the use site.
        bit          sel_hptw;             // HPTW owns the bus
        logic        if_fault_pending_q;   // IFAULT_DELIVER_FIX
        logic        ifault_redirect_armed_q; // IFAULT_DELIVER_FIX
        logic [63:0] mem_addr;             // MEM-stage address (64 bits)
        // VCS-XZ-FIX (2026-06-23): forward-declare hptw_pcspill BEFORE its first
        // use at the I-MMU instantiation (~line 1076). It was previously only
        // declared at its assignment (~line 2016, AFTER first use). Vivado does
        // whole-file elaboration and resolved the 64-bit net, but VCS X-2025.06
        // creates an IMPLICIT 1-bit, UNDRIVEN net at the use site per LRM, then
        // ignores the later `wire [63:0]` ("second declaration ignored"). Result:
        // the I-MMU/HPTW VAdr = {2'b00, 1'bz} = high-Z fetch address from reset,
        // a permanent InstrAccessFault loop (VA=...000Z). This is a real latent
        // bug only masked on silicon by FF-init luck. Declaring it here (and
        // turning the line-2016 declaration into a plain continuous `assign`)
        // gives the intended 64-bit net, declared before use.
        logic [63:0] hptw_pcspill;
        logic [63:0] pc_jump_exe, pc_jump_mem;
        logic [63:0] result_wb;                                     // also should be 64 bits!
        logic [63:0] tvec, trap_base_pc, trap_pc,  trap_return_pc, misa_csr_reg;
        logic [63:0] trap_pc_tmp;
        logic [5:0]  trap_cause;
        // trap_ret_mem already declared as output port
        // hw048: ILA visibility — trap signals
        logic        trap_mret_id, trap_mret_exe, trap_mret_mem;
        logic        trap_sret_id, trap_sret_exe, trap_sret_mem;
        logic        trap_mret;
        logic        trap_sret;
        // logic        trap_ret_id, trap_ret_exe;
    
    
        logic        reg_write_id_, reg_write_exe;
        logic        alu_src_exe;
        logic        mem_write_exe;
        logic        branch_exe;
        logic        jump_exe, jump_wb;
        logic        lui_exe, lui_mem, lui_wb;
        logic        auipc_exe, auipc_mem, auipc_wb;
        logic        jal_exe, jal_mem, jal_wb;
        logic        zero_exe;
        logic        csr_en_id, csr_en_exe, csr_en_mem;
        logic        csr_inst_id, csr_inst_exe, csr_inst_mem;  
        logic        sret_inst_id; 
        logic        mret_inst_id; 
        logic        wfi_inst_id;  
        logic        pc_sel_wb; // used in the trap logic 
        logic        is_comp_if2;
        logic        is_word_exe;
    
    
        // atomic extension (_data go to 64 bits!)
        logic        is_atomic_exe;
        logic [4:0]  fun5_mem;
        logic        mem_write_req_mem;
        logic        mem_to_reg_req_mem;
        logic [63:0] mem_wdata_frw_mem;
        logic [63:0] atomic_unit_wdata_mem;
        logic        atomic_unit_valid_rd_mem;
        logic [63:0] mem_rdata_wb;
    
        /// additional signal for crypto result (signals now 64 bits wide!)
        logic [63:0] result_exe;
        logic [63:0] crypto_result_exe;                     
        logic [63:0] alu_result_exe, alu_result_mem;
        logic [63:0] result_mem;
        logic [63:0] rdata2_frw_mem;
        logic [63:0] current_pc_if1;
        logic [63:0] current_pc_if2, pc_plus_2_if2, pc_plus_4_if2;
        logic [31:0] inst_if2;
        logic [11:0] csr_addr_id, csr_addr_exe, csr_addr_mem;                       // addr to reg file?
        logic [31:0] inst_if2_uncomp;
    
        logic        is_mul_id;
        logic        is_div_id;
        logic [63:0] mul_result_mem;                                 // now 64 bits wide
        logic [63:0] div_result;                                                    // now 64 bits wide
        // logic [4:0]  mul_rd;
    `ifdef tracer
        logic [63:0] div_pc;                                                        // now 64 bits wide
        logic [31:0] div_inst;
    `endif
        logic [$clog2(ROB_DEPTH)-1:0] div_rob_id;
    
        logic        reg_write_mem_;
    
    
        // exeptions support (5 exceptions supported yet)
        logic        ecall_inst_id, ecall_exe, ecall_mem; 
        logic        inst_addr_malign_mem;
        logic        inst_access_fault_mem;
        logic        load_addr_malign_mem;
        logic        load_access_fault_mem;
        logic        illegal_inst_exe, illegal_inst_mem;
        logic        csr_illegal_access;
        logic        store_amo_addr_malign_mem;
        logic        store_amo_access_fault_mem;
        logic        ebreak_inst_id, ebreak_inst_exe;
    
    
        logic inst_valid_if2, inst_valid_id, inst_valid_exe;
    
        logic is_montgomery_mem, is_montgomery_wb;
    
        //Virtual Memory
        bit [63 : 0] PTE;
        bit [1 : 0] PageType;
        bit [ 1 : 0] PreLSURWM, LSUAtomicM;
        bit DTLBWriteM, ITLBWriteF;

        bit DataUpdateDAM;
        bit DTLBMissOrUpdateDAM;
        bit [63 : 0] mem_addr_mem_virt;
        bit LSULoadAccessFaultM, LSUStoreAmoAccessFaultM;
        bit LSULoadPageFaultM, LSUStoreAmoPageFaultM;
        bit [63:0] atomic_unit_wdata_intermediate; // Intermediate signal
        bit [6 : 0] fun7_mem;
    
        // ROB signals 
        logic [$clog2(ROB_DEPTH)-1:0] next_rob_id;
        logic [$clog2(ROB_DEPTH)-1:0] rob_id_id, rob_id_exe, rob_id_mem;
        // rob_id_wb is now an output port
        logic [$clog2(ROB_DEPTH)-1:0] flush_reg_id;
        logic flush_rst;
        logic rob_stall;
        logic rob_empty;
        logic [$clog2(ROB_DEPTH)-1:0] rob_head;
        logic lsu_st_direct_valid;
`ifdef PCWITNESS
    logic [63:0] pcwit_trig_w, pcwit_v0_w, pcwit_v1_w, pcwit_v2_w, pcwit_cnt_w, pcwit_bad_w, pcwit_badi_w;
`ifdef STWATCH
    // ---- STORE-ADDRESS WATCHPOINT (the instrument PCWITNESS cannot be) ----
    // PCWITNESS latches rd_data, which is meaningless for a store. To answer "WHICH store wrote
    // this address", watch the MEM-stage store port directly. All three signals already exist here
    // (they are exported as dbg_w_st_addr / dbg_w_st_data), so this needs NO cross-module plumbing.
    //   CSR 0x7D0 (RW) watch address — set over JTAG before resume, no rebuild per target
    //   CSR 0x7D1 (RO) PC of the FIRST store that matched
    //   CSR 0x7D2 (RO) the data it wrote
    //   CSR 0x7D3 (RO) {stores_total[63:32], matches[31:0]}  <- POSITIVE CONTROL
    // stores_total == 0 => the watchpoint never ran => ANY reading is VOID.
    logic [63:0] stw_addr_w;                 // from csr_file (CSR 0x7D0)
    logic [63:0] stw_pc_q, stw_data_q;
    logic [31:0] stw_hit_q, stw_all_q;
    logic        stw_valid_q;

    // ---- BADPTR: address-INDEPENDENT catch for the bit-0 pointer corruption ----
    // The defect (2026-08-06) is a stored kernel pointer with bit 0 SET. Kernel `list_head`
    // pointers are ALWAYS 8-aligned, so "kernel-VA-shaped but not 8-aligned" is an invariant
    // violation that needs NO prior knowledge of the address — which matters because the failure
    // is NON-DETERMINISTIC (addresses differ every boot) and the corrupt address is only learned
    // from the UART warning AFTER the fact, far too late to arm an address match.
    //   CSR 0x7D4 PC of the first offending store   0x7D5 the data it wrote
    //   CSR 0x7D6 {valid, count}   (stores_total in 0x7D3 remains the positive control)
    logic [63:0] bp_pc_q, bp_data_q, bp_addr_q;
    logic [63:0] bp_val_w;            // CSR 0x7D7 (RW) — the exact store data to watch for
    logic [31:0] bp_cnt_q;
    logic        bp_valid_q;
    // Require the kernel direct-map prefix actually observed in the corruption (0xffffffd8)
    // rather than a bare 0xff, to cut false hits from longs/masks/poison values.
`ifdef BADPTR_SIMLOOSE
    // SIM-ONLY positive control: drop the kernel-prefix requirement so ordinary riscv-dv stores
    // (which never contain kernel VAs) can exercise the latch and counters. NEVER for silicon.
    wire bp_bad = mem_write_mem && (mem_wdata_frw_mem[2:0] != 3'b000);
`else
    // v2 (2026-08-06): EXACT-VALUE match, CSR-programmable via 0x7D7.
    // v1 used a loose shape predicate ("kernel-VA-ish and not 8-aligned") and latched an innocent
    // register spill (`sd s1,696(sp)` in unflatten_dt_nodes) on the first hit — ordinary 4-aligned
    // pointers satisfy it all over a real boot. riscv-dv could not expose that: it has NO kernel
    // pointers. The corrupt value is now KNOWN and REPRODUCIBLE across two boots, so match it
    // exactly and the latched PC is unambiguously the writer.
    wire bp_bad = mem_write_mem
               && (bp_val_w != 64'd0)
               && (mem_wdata_frw_mem == bp_val_w);
`endif

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        bp_pc_q <= '0; bp_data_q <= '0; bp_addr_q <= '0; bp_cnt_q <= '0; bp_valid_q <= 1'b0;
      end else if (bp_bad) begin
        bp_cnt_q <= bp_cnt_q + 32'd1;
        if (!bp_valid_q) begin
          bp_valid_q <= 1'b1;
          bp_pc_q    <= current_pc_mem;
          bp_data_q  <= mem_wdata_frw_mem;
          bp_addr_q  <= mem_addr_mem;
        end
      end
    end

    wire stw_is_store = mem_write_mem;
`ifdef STWATCH_SIMALL
    // SIM-ONLY positive control: match EVERY store, so matches must equal stores_total. Proves the
    // latch, both counters and the CSR read path end-to-end. NEVER set this for silicon — there the
    // address is written into CSR 0x7D0 over JTAG.
    wire stw_match    = stw_is_store;
`elsif STWATCH_PCMODE
    // 2026-08-06 ADDRESS-BY-PC MODE — the DUAL of the normal watchpoint.
    // Normal STWATCH answers "which PC wrote this address". That cannot answer the question left
    // open by the attribution run: our store COMMITS (88 hits) but is not the last writer of the
    // address it targets, so either it presented a DIFFERENT address, or it was dropped between
    // commit and the memory port. To tell those apart we must watch the PC and capture the ADDRESS.
    //
    // No new CSR is needed: the armed value in 0x7D0 self-describes which mode is meant.
    // `mem_addr_mem` is a POST-MMU PHYSICAL address (see data_path.sv:2579) and on this SoC is a
    // ~32-bit value, so bit 63 is always 0. A kernel PC is a SIGN-EXTENDED VA, so bit 63 is always 1.
    // Hence bit 63 of the armed value is a free, unambiguous mode bit.
    //   arm 0x00000000828037c8 -> address mode (unchanged behaviour)
    //   arm 0xffffffff8017bcbc -> PC mode: capture the ADDRESS that PC stored to
    // In PC mode the two capture slots are repurposed:
    //   0x7D1 (stw_pc_q)   <- mem_addr_mem        the address the store actually presented
    //   0x7D2 (stw_data_q) <- mem_wdata_frw_mem   the data it actually carried
    wire        stw_pcmode = stw_addr_w[63];
    wire [63:0] stw_cmp    = stw_pcmode ? current_pc_mem : mem_addr_mem;
    wire stw_match    = stw_is_store && (stw_addr_w != 64'd0) && (stw_cmp == stw_addr_w);
`else
    wire stw_match    = stw_is_store && (stw_addr_w != 64'd0) && (mem_addr_mem == stw_addr_w);
`endif

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        stw_pc_q <= '0; stw_data_q <= '0; stw_hit_q <= '0; stw_all_q <= '0; stw_valid_q <= 1'b0;
      end else begin
        if (stw_is_store) stw_all_q <= stw_all_q + 32'd1;   // positive control
        if (stw_match) begin
          stw_hit_q <= stw_hit_q + 32'd1;
`ifdef STWATCH_LAST
          // 2026-08-06 ATTRIBUTION MODE: keep the LAST match, not the first.
          // Sticky-first is useless when the watched address is a STACK SLOT reused by many
          // frames: it latches whichever unrelated function touched it earliest in the boot
          // (measured: 604 matches, first from an unrelated PC), so it can never say WHO wrote
          // the value that is actually sitting there at the fault.
          // Keeping the LAST match names the final writer before the core stopped retiring:
          //   pc == the store under test, data == 0        -> the write was LOST after MEM
          //   pc == some other PC, data == that stale value-> something wrote into this frame
          // Both readings are decisive; sticky-first gives neither.
          stw_valid_q <= 1'b1;
`ifdef STWATCH_PCMODE
          // PC mode repurposes the PC slot to hold the ADDRESS the store presented (see the
          // mode-bit note at the stw_match definition). Address mode keeps the original meaning.
          stw_pc_q    <= stw_pcmode ? mem_addr_mem : current_pc_mem;
`else
          stw_pc_q    <= current_pc_mem;
`endif
          stw_data_q  <= mem_wdata_frw_mem;
`else
          if (!stw_valid_q) begin                           // sticky: keep the FIRST match
            stw_valid_q <= 1'b1;
            stw_pc_q    <= current_pc_mem;
            stw_data_q  <= mem_wdata_frw_mem;
          end
`endif
        end
      end
    end

    final begin
      $display("[STWATCH] watch_addr=%h stores_total=%0d matches=%0d valid=%0b pc=%h data=%h",
               stw_addr_w, stw_all_q, stw_hit_q, stw_valid_q, stw_pc_q, stw_data_q);
      $display("[BADPTR] valid=%0b count=%0d pc=%h addr=%h data=%h",
               bp_valid_q, bp_cnt_q, bp_pc_q, bp_addr_q, bp_data_q);
      if (stw_all_q == 0)
        $display("[STWATCH] *** stores_total=0 -- watchpoint never ran; ANY reading is VOID ***");
    end
`endif

`ifdef FWDSEL2_WITNESS
    // =================================================================================
    // FWDSEL2 (2026-08-06): the EXE-side dual of FWDSEL. FWDSEL proved ID serves the
    // CORRECT base from the RF while the committed MEM address is stale -- so capture the
    // EXE stage: when the armed PC occupies EXE, stage {forward_rd1_exe, inst_valid_mem,
    // inst_valid_wb, rd_mem, rd_wb, rdata1_frw_exe[49:0]}; promote at that PC's commit.
    // Read via REPURPOSED CSR 0x7D6 (BADPTR BPINFO -- idle all session) under this ifdef.
    //   [63:62] forward_rd1_exe  [61] inst_valid_mem  [60] inst_valid_wb
    //   [59:55] rd_mem           [54:50] rd_wb        [49:0] rdata1_frw_exe[49:0]
    // =================================================================================
    logic [63:0] fws2_pend_q, fws2_prom_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        fws2_pend_q <= '0; fws2_prom_q <= '0;
      end else begin
        if (current_pc_exe == stw_addr_w && stw_addr_w != 64'd0)
          fws2_pend_q <= {forward_rd1_exe, inst_valid_mem, inst_valid_wb,
                          rd_mem, rd_wb, rdata1_frw_exe[49:0]};
        if (rob_head_commit && (commit_exception_pc == stw_addr_w))
          fws2_prom_q <= fws2_pend_q;
      end
    end
`endif

`ifdef FWDSEL_WITNESS
    // =================================================================================
    // FWDSEL (2026-08-06): WHICH PATH serves the base register of the armed PC?
    // Green test proved the stale s0 is NOT the (now gen-guarded) 3'b100 ROB-forward case.
    // Suspects: the 3'b000 "no-forward" case (which still resolves to rob_rs1_data via
    // data_path:1855 when rst_rs1_valid==0 -- NO ready/gen check on that route), and the
    // EXE-stage bypasses. Stage {select, rst_valid, value} every cycle the armed PC is in
    // ID; promote at that PC's commit (same semantics as STWATCH_CADDR). CSR 0x7CF (RO):
    //   [63:61] forward_rd1_id   [60] rst_rs1_valid   [55:0] served value low 56 bits
    // =================================================================================
    logic [63:0] fws_pend_q, fws_prom_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        fws_pend_q <= '0; fws_prom_q <= '0;
      end else begin
        if (current_pc_id == stw_addr_w && stw_addr_w != 64'd0)
          fws_pend_q <= {forward_rd1_id, rst_rs1_valid, 4'd0, reg_rdata1_id[55:0]};
        if (rob_head_commit && (commit_exception_pc == stw_addr_w))
          fws_prom_q <= fws_pend_q;
      end
    end
`endif

`ifdef MEMCTX
    // =================================================================================
    // MEMCTX v2 (2026-08-07): STAGE UNCONDITIONALLY AT MEM, PROMOTE AT THE MISMATCH.
    // v1 gated the MEM capture on `bcmp_a_v` (set only at the known-good store's COMMIT).
    // The core commits IN ORDER but executes OOO, so PC_B reaches MEM BEFORE that commit —
    // the trigger was unreachable and captured 0 events across 2 real mismatches.
    // v2 uses the promote-at-commit shape that has fired reliably all session.
    // 0x7C7[63:32]: [63:59] rob_id_mem [58:56] forward_rd1_id [55:54] forward_rd1_exe
    //   [53] rst_rs1_valid [52] id_exe_reg_en [51] exe_mem_reg_en [50] lsu_stall
    //   [49] trap [48] pc_sel_mem [47] sel_hptw [46:42] rob_n [41:37] rob_head [36:32] rsvd
    // =================================================================================
    logic [31:0] memctx_p, memctx_q;
    logic [31:0] memctx_id_p, memctx_id_q;
`ifdef TRIPOINT
    logic [22:0] tri_exe_p, tri_exe_q, tri_mem_p, tri_mem_q;
`endif
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin memctx_p <= '0; memctx_q <= '0; memctx_id_p <= '0; memctx_id_q <= '0;
`ifdef TRIPOINT
        tri_exe_p <= '0; tri_exe_q <= '0; tri_mem_p <= '0; tri_mem_q <= '0;
`endif
      end
      else begin
        // v3 (2026-08-07): sample ID-STAGE controls IN THE ID STAGE. v2 sampled
        // forward_rd1_id/rst_rs1_valid at the store's MEM cycle, where they belong to a
        // YOUNGER instruction — the readings never described this store.
        if ((current_pc_id == bp_val_w) && bp_val_w != 64'd0)
          memctx_id_p <= { forward_rd1_id, rst_rs1_valid, rs1_rob_id[4:0], reg_rdata1_id[22:0] };
`ifdef TRIPOINT
        // 3-POINT: the SAME base value sampled in EACH stage, in its OWN stage. ID is proven
        // CORRECT and the MEM EA is WRONG, so the first stage that deviates NAMES the latch.
        if ((current_pc_exe == bp_val_w) && bp_val_w != 64'd0) tri_exe_p <= reg_rdata1_exe[22:0];
        if ((current_pc_mem == bp_val_w) && bp_val_w != 64'd0) tri_mem_p <= reg_rdata1_mem[22:0];
`endif
        if ((current_pc_mem == bp_val_w) && bp_val_w != 64'd0)
          memctx_p <= { rob_id_mem[4:0], forward_rd1_id, forward_rd1_exe,
                        rst_rs1_valid, id_exe_reg_en, exe_mem_reg_en, lsu_stall,
                        trap, pc_sel_mem, sel_hptw, rob_n[4:0], rob_head[4:0], 5'd0 };
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0
            && bcmp_a_v && ((eaw2_ld_p + 64'd136) != bcmp_a_p) && (bcmp_bad == 16'd0))
          begin memctx_q <= memctx_p; memctx_id_q <= memctx_id_p;
`ifdef TRIPOINT
                tri_exe_q <= tri_exe_p; tri_mem_q <= tri_mem_p;
`endif
          end
      end
    end
`endif

`ifdef TRIATTR
    // =================================================================================
    // TRIATTR (2026-08-07): closes the TWO holes cycle 26 left open. Requires TRIPOINT.
    //
    // (1) ATTRIBUTION. Cycle 26's three samples were not rob_id-tagged, so "same
    //     instruction" was inferred, not proven. Tag each stage sample with its rob_id and
    //     record the COMMITTING rob_head at the freeze.
    //     ⚠ PRE-COMMITTED READING — do NOT invert this when the data lands:
    //       tri_mem_rid != tri_cmt_rid  => MEM was presenting a DIFFERENT ROB entry than the
    //                                      one that committed. That IS the stale-bundle
    //                                      signature. It is NOT a failed measurement and
    //                                      must NOT be discarded as a confound.
    //       all three equal             => one instruction throughout, so a wrong
    //                                      reg_rdata1_mem beside a correct reg_rdata1_exe
    //                                      means the exe_mem register mis-captured the field.
    //
    // (2) ADDRESS vs SIBLING FIELD. Cycle 26 sampled reg_rdata1_mem, which for a PLAIN store
    //     is a carried-along field — the address is alu_result_mem
    //     (mem_addr = is_atomic_mem ? reg_rdata1_mem : alu_result_mem). Sample alu_result_mem
    //     at the SAME cycle and publish the EA-derived bases so the MEM sample can be tied to
    //     the address that actually issued:
    //       tri_mem_q == bcmp_b_q  => whole bundle stale; cycle-26 reading CONFIRMED
    //       tri_mem_q != bcmp_b_q  => per-field: reg_rdata1 and alu_result disagree
    //     (bcmp_b_p = eaw2_ld_p + 136, and eaw2_ld_p <= alu_result_mem at :1138 — the legacy
    //      "LOAD EA" name is wrong; it is this store's real EA.)
    //
    // Readout:
    //   0x7D1 = {bcmp_a_q[22:0], bcmp_b_q[22:0], exe_rid[4:0], mem_rid[4:0], cmt_rid[4:0], 3'd0}
    //   0x7D2 = {tri_alu_q[22:0], tri_exe_q[22:0], memctx_id_q[17:0]}
    //   0x7C7 = {tri_mem_q[22:0], ctl[8:0], bcmp_pairs[15:0], bcmp_bad[15:0]}
    //     ctl = {flush_rst, flush_stale_mem, mem_wb_reg_en, exe_mem_reg_en, id_exe_reg_en,
    //            lsu_stall, trap, pc_sel_mem, rob_head_commit} at the MEM cycle.
    //     flush_rst + flush_stale_mem are here because they are the exact pair named by the
    //     mechanism story at data_path.sv:~3059 (flush fires, exe_mem clear suppressed by
    //     mem_wb_reg_en=0, wrong-path instruction survives in exe_mem).
    //
    // Own registers only — nothing here is driven by any other always_ff (no MULTIDRIVEN).
    // =================================================================================
    logic [22:0] tri_alu_p, tri_alu_q;
    logic [4:0]  tri_exe_rid_p, tri_exe_rid_q, tri_mem_rid_p, tri_mem_rid_q, tri_cmt_rid_q;
    logic [8:0]  tri_ctl_p, tri_ctl_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        tri_alu_p     <= '0; tri_alu_q     <= '0;
        tri_exe_rid_p <= '0; tri_exe_rid_q <= '0;
        tri_mem_rid_p <= '0; tri_mem_rid_q <= '0; tri_cmt_rid_q <= '0;
        tri_ctl_p     <= '0; tri_ctl_q     <= '0;
      end else begin
        if ((current_pc_exe == bp_val_w) && bp_val_w != 64'd0)
          tri_exe_rid_p <= rob_id_exe[4:0];
        if ((current_pc_mem == bp_val_w) && bp_val_w != 64'd0) begin
          tri_alu_p     <= alu_result_mem[22:0];
          tri_mem_rid_p <= rob_id_mem[4:0];
          tri_ctl_p     <= { flush_rst, flush_stale_mem, mem_wb_reg_en, exe_mem_reg_en,
                             id_exe_reg_en, lsu_stall, trap, pc_sel_mem, rob_head_commit };
        end
        // SAME freeze condition as the TRIPOINT promote: the FIRST EA-derived mismatch only,
        // so every register in this block describes the same single defect event.
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0
            && bcmp_a_v && ((eaw2_ld_p + 64'd136) != bcmp_a_p) && (bcmp_bad == 16'd0))
          begin
            tri_alu_q     <= tri_alu_p;
            tri_exe_rid_q <= tri_exe_rid_p;
            tri_mem_rid_q <= tri_mem_rid_p;
            tri_cmt_rid_q <= rob_head[4:0];
            tri_ctl_q     <= tri_ctl_p;
          end
      end
    end
`endif

`ifdef MEMSLOT
    // =================================================================================
    // MEMSLOT (2026-08-07, cycle 28) — rob_id-INDEXED capture. Fixes the confound that
    // invalidated cycles 26 and 27.
    //
    // THE BUG IN THE OLD WITNESSES: `tri_mem_p <= ... when (current_pc_mem == bp_val_w)`
    // latches "the LAST time this PC was at MEM". Promote-at-commit then copies that value —
    // but it belongs to whatever INSTANCE of the PC was last at MEM, which is NOT the
    // instruction committing. Cycle 27 proved it: exe_rid=31, cmt_rid=31, but **mem_rid=26**.
    // Different ROB entry, different stack frame => cycle 26's "base wrong at MEM" was
    // comparing two different instructions. (Aggravated by `lsu_st_direct_valid`: a store at
    // the ROB head commits in the SAME cycle it presents at MEM, so the promote reads a `_p`
    // latched before that instance's own MEM write.)
    //
    // THE FIX: index every sample by its own rob_id, then read the COMMITTING entry's slot.
    //
    // THE PAYOFF — a defect test contained ENTIRELY WITHIN ONE INSTRUCTION:
    //     mslot_addr[rob_head] + 136  ==  mslot_exe[rob_head] ?
    // i.e. this store's OWN effective address, re-derived, vs this store's OWN EXE-stage base.
    // No comparison against a neighbouring store, no frame assumption, no reliance on the
    // known-good control store. If they differ, the base was corrupted between EXE and the
    // memory port for THAT instruction — unambiguous.  (`sd a5,-136(s0)` => base = EA + 136.)
    //
    // 0x7C7 deliberately still carries the OLD confounded BASECMP counters, so ONE boot shows
    // old vs new side by side and settles whether the 1-in-288 "rate" was ever real.
    //
    // Readout:
    //   0x7D1 = {ms_exe_q[22:0], ms_base_q[22:0], ms_ctl_q[8:0], 9'd0}
    //   0x7D2 = {9'd0, ms_addr_q[22:0], ms_hits_q[15:0], ms_bad_q[15:0]}
    //   0x7C7 = OLD {tri_mem_q, tri_ctl_q, bcmp_pairs, bcmp_bad}  (confounded, for comparison)
    // ms_hits_q is the POSITIVE CONTROL: 0 => the store never committed => VOID, not "clean".
    // =================================================================================
    logic [22:0] mslot_exe  [ROB_DEPTH];
    logic [22:0] mslot_base [ROB_DEPTH];
    logic [22:0] mslot_addr [ROB_DEPTH];
    logic [8:0]  mslot_ctl  [ROB_DEPTH];
    logic [22:0] ms_exe_q, ms_base_q, ms_addr_q;
    logic [8:0]  ms_ctl_q;
    logic [15:0] ms_hits_q, ms_bad_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int m = 0; m < ROB_DEPTH; m++) begin
          mslot_exe[m]  <= '0; mslot_base[m] <= '0;
          mslot_addr[m] <= '0; mslot_ctl[m]  <= '0;
        end
        ms_exe_q <= '0; ms_base_q <= '0; ms_addr_q <= '0; ms_ctl_q <= '0;
        ms_hits_q <= '0; ms_bad_q <= '0;
      end else begin
        if ((current_pc_exe == bp_val_w) && bp_val_w != 64'd0)
          mslot_exe[rob_id_exe] <= reg_rdata1_exe[22:0];
        if ((current_pc_mem == bp_val_w) && bp_val_w != 64'd0) begin
          mslot_base[rob_id_mem] <= reg_rdata1_mem[22:0];
          mslot_addr[rob_id_mem] <= alu_result_mem[22:0];
          mslot_ctl [rob_id_mem] <= { flush_rst, flush_stale_mem, mem_wb_reg_en, exe_mem_reg_en,
                                      id_exe_reg_en, lsu_stall, trap, pc_sel_mem, rob_head_commit };
        end
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          if (ms_hits_q != 16'hffff) ms_hits_q <= ms_hits_q + 16'd1;
          // SELF-CONSISTENCY of ONE instruction: its own EA+136 must equal its own EXE base.
          if ((mslot_addr[rob_head] + 23'd136) != mslot_exe[rob_head]) begin
            if (ms_bad_q == 16'd0) begin
              ms_exe_q  <= mslot_exe [rob_head];
              ms_base_q <= mslot_base[rob_head];
              ms_addr_q <= mslot_addr[rob_head];
              ms_ctl_q  <= mslot_ctl [rob_head];
            end
            if (ms_bad_q != 16'hffff) ms_bad_q <= ms_bad_q + 16'd1;
          end
        end
      end
    end
`endif

`ifdef LDSLOT
    // =================================================================================
    // LDSLOT (2026-08-07, cycle 29) — the LOAD side, rob_id-indexed. Requires MEMSLOT.
    //
    // From the real disassembly (vmlinux byte-matching the booted image):
    //     8017bcbc  sd a5,-136(s0)   spills `order`      <- armed on 0x7D7 (bp_val_w)
    //     8017bd50  ld a5,-136(s0)   reads `order` back  <- armed on 0x7C8 (pcwit_trig_w)
    // Both use the SAME s0 and the SAME -136 offset, so within one call their effective
    // addresses MUST BE IDENTICAL. That makes store-EA vs load-EA a clean, instruction-exact
    // test needing no frame assumption.
    //
    // AND it tests the ORIGINAL symptom directly: the store wrote a5=0 (129/129) yet the load
    // read back 0xffffffff8017d904 — the return address of `jal prep_new_page`, i.e. saved-`ra`
    // frame data. So capture the store's DATA and the load's COMMITTED DATA and compare:
    //     addresses differ  => a BASE is corrupted (and which side is now named)
    //     addresses equal but DATA differs => the write never reached memory, or something
    //                                          overwrote the slot => STORE->DRAM path
    // These two counters separate the two hypotheses that have been conflated all session.
    //
    // Readout (repurposes the idle PCWITNESS result CSRs):
    //   0x7C9 = {ld_exe_q[22:0], ld_addr_q[22:0], ld_ctl_q[8:0], 9'd0}
    //   0x7CA = {st_addr_q2[22:0], ld_hits_q[15:0], ld_bad_q[11:0], lddat_bad_q[11:0], 1'd0}
    //   0x7CB = {ld_data_q[31:0], st_data_q[31:0]}
    // ld_hits_q is the POSITIVE CONTROL: 0 => the load never committed => VOID, not "clean".
    // =================================================================================
    logic [22:0] lslot_exe [ROB_DEPTH];
    logic [22:0] lslot_addr[ROB_DEPTH];
    logic [8:0]  lslot_ctl [ROB_DEPTH];
    logic [31:0] sdata_arr [ROB_DEPTH];
    logic [22:0] ld_exe_q, ld_addr_q, st_addr_q2;
    logic [8:0]  ld_ctl_q;
    logic [31:0] ld_data_q, st_data_q;
    logic [15:0] ld_hits_q;
    logic [11:0] ld_bad_q, lddat_bad_q;
    logic        st_seen_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int k = 0; k < ROB_DEPTH; k++) begin
          lslot_exe[k] <= '0; lslot_addr[k] <= '0; lslot_ctl[k] <= '0; sdata_arr[k] <= '0;
        end
        ld_exe_q <= '0; ld_addr_q <= '0; st_addr_q2 <= '0; ld_ctl_q <= '0;
        ld_data_q <= '0; st_data_q <= '0; ld_hits_q <= '0;
        ld_bad_q <= '0; lddat_bad_q <= '0; st_seen_q <= 1'b0;
      end else begin
        // ---- STORE side: its data, indexed by rob_id; promoted at its own commit ----
        if ((current_pc_mem == bp_val_w) && bp_val_w != 64'd0)
          sdata_arr[rob_id_mem] <= mem_wdata_frw_mem[31:0];
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          st_addr_q2 <= mslot_addr[rob_head];   // this store's OWN EA (MEMSLOT array)
          st_data_q  <= sdata_arr [rob_head];   // this store's OWN data
          st_seen_q  <= 1'b1;
        end
        // ---- LOAD side ----
        if ((current_pc_exe == pcwit_trig_w) && pcwit_trig_w != 64'd0)
          lslot_exe[rob_id_exe] <= reg_rdata1_exe[22:0];
        if ((current_pc_mem == pcwit_trig_w) && pcwit_trig_w != 64'd0) begin
          lslot_addr[rob_id_mem] <= alu_result_mem[22:0];
          lslot_ctl [rob_id_mem] <= { flush_rst, flush_stale_mem, mem_wb_reg_en, exe_mem_reg_en,
                                      id_exe_reg_en, lsu_stall, trap, pc_sel_mem, rob_head_commit };
        end
        if (rob_head_commit && (commit_exception_pc == pcwit_trig_w) && pcwit_trig_w != 64'd0) begin
          if (ld_hits_q != 16'hffff) ld_hits_q <= ld_hits_q + 16'd1;
          // TEST 1 — ADDRESS: this load's own EA vs the last committed store's own EA.
          if (st_seen_q && (lslot_addr[rob_head] != st_addr_q2) && (ld_bad_q != 12'hfff))
            ld_bad_q <= ld_bad_q + 12'd1;
          // TEST 2 — DATA: what the load actually returned vs what the store actually wrote.
          if (st_seen_q && (commit_data[31:0] != st_data_q)) begin
            if (lddat_bad_q == 12'd0) begin        // freeze the FIRST data divergence
              ld_exe_q  <= lslot_exe [rob_head];
              ld_addr_q <= lslot_addr[rob_head];
              ld_ctl_q  <= lslot_ctl [rob_head];
              ld_data_q <= commit_data[31:0];
            end
            if (lddat_bad_q != 12'hfff) lddat_bad_q <= lddat_bad_q + 12'd1;
          end
        end
      end
    end
`endif

`ifdef LDDATA
    // =================================================================================
    // LDDATA (2026-08-07, cycle 30) — THE DATA PATH. Requires MEMSLOT + LDSLOT.
    //
    // CYCLE 29 ESTABLISHED: the load's ADDRESS is provably correct (its own EA+136 == its own
    // EXE base, instruction-exact) yet it COMMITTED 0xFFFFFFFF where the store wrote 0.
    // Forward-simulated, a5=-1 reproduces the observed stval exactly. So the defect is in the
    // DATA path. This build subdivides that path:
    //
    //   commit_data == lsu_data  and both WRONG  => the MEMORY SYSTEM returned wrong data
    //                                               (cache / store-forward / DRAM)
    //   lsu_data CORRECT, commit_data WRONG      => the ROB / writeback corrupted it AFTER
    //                                               the memory system delivered it
    // `d_lsucmt_q` counts exactly that disagreement, so the two are never conflated.
    //
    // ALSO FIXES the cycle-29 artefact: a ROB-head store commits in the SAME cycle it presents
    // at MEM (`lsu_st_direct_valid`), so a nonblocking array write is invisible to a same-cycle
    // array read -> cycle 29 read reset values (all-zero) and the decoder reported a phantom
    // ms_bad=2. Every array read below therefore has an explicit SAME-CYCLE BYPASS.
    //
    // Data is captured FULL 64-BIT: low-32 cannot tell 0x00000000_FFFFFFFF from
    // 0xFFFFFFFF_FFFFFFFF, and the SIGN is what decides the `bge` that drives the whole bug.
    //
    // Readout:
    //   0x7C9 = commit_data (64)      what the load actually wrote to its register
    //   0x7CA = lsu_data    (64)      what the memory system handed the ROB for that load
    //   0x7CB = {hits[15:0], datbad[15:0], lsucmt_bad[15:0], 16'd0}
    //   0x7D1 = {ld_ea[22:0], st_ea[22:0], ld_exe_base[17:0]}
    //   0x7D2 = store_data (64)       what the store actually wrote
    // hits==0 => VOID (the load never committed), NOT "clean".
    // =================================================================================
    logic [63:0] lsudat_arr  [ROB_DEPTH];
    logic [63:0] stdat64_arr [ROB_DEPTH];
    logic [22:0] ldea_arr    [ROB_DEPTH];
    logic [22:0] ldexe_arr   [ROB_DEPTH];
    logic [63:0] d_cmt_q, d_lsu_q, d_st_q, stdat_last_q;
    logic [22:0] d_ldea_q, d_stea_q, d_ldexe_q, stea_last_q;
    logic [15:0] d_hits_q, d_bad_q, d_lsucmt_q;

    // ---- same-cycle bypasses: the array write this cycle is not visible to a read this cycle
    wire ld_same_w  = (current_pc_mem == pcwit_trig_w) && (pcwit_trig_w != 64'd0)
                      && (rob_id_mem == rob_head);
    wire st_same_w  = (current_pc_mem == bp_val_w) && (bp_val_w != 64'd0)
                      && (rob_id_mem == rob_head);
    wire [63:0] lsu_sel_w = (lsu_rob_complete_mem && (lsu_rob_id_mem == rob_head))
                            ? lsu_rob_data_mem : lsudat_arr[rob_head];
    wire [22:0] ldea_sel_w = ld_same_w ? alu_result_mem[22:0] : ldea_arr[rob_head];

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int q = 0; q < ROB_DEPTH; q++) begin
          lsudat_arr[q] <= '0; stdat64_arr[q] <= '0; ldea_arr[q] <= '0; ldexe_arr[q] <= '0;
        end
        d_cmt_q <= '0; d_lsu_q <= '0; d_st_q <= '0; stdat_last_q <= '0;
        d_ldea_q <= '0; d_stea_q <= '0; d_ldexe_q <= '0; stea_last_q <= '0;
        d_hits_q <= '0; d_bad_q <= '0; d_lsucmt_q <= '0;
      end else begin
        // every load completion: remember what the memory system returned, by rob_id
        if (lsu_rob_complete_mem) lsudat_arr[lsu_rob_id_mem] <= lsu_rob_data_mem;
        // STORE side
        if ((current_pc_mem == bp_val_w) && bp_val_w != 64'd0)
          stdat64_arr[rob_id_mem] <= mem_wdata_frw_mem;
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          stea_last_q  <= st_same_w ? alu_result_mem[22:0] : mslot_addr[rob_head];
          stdat_last_q <= st_same_w ? mem_wdata_frw_mem    : stdat64_arr[rob_head];
        end
        // LOAD side
        if ((current_pc_exe == pcwit_trig_w) && pcwit_trig_w != 64'd0)
          ldexe_arr[rob_id_exe] <= reg_rdata1_exe[22:0];
        if ((current_pc_mem == pcwit_trig_w) && pcwit_trig_w != 64'd0)
          ldea_arr[rob_id_mem] <= alu_result_mem[22:0];
        if (rob_head_commit && (commit_exception_pc == pcwit_trig_w) && pcwit_trig_w != 64'd0) begin
          if (d_hits_q != 16'hffff) d_hits_q <= d_hits_q + 16'd1;
          // TEST A — the round trip: did the load commit what the store wrote?
          if (commit_data != stdat_last_q) begin
            if (d_bad_q == 16'd0) begin           // freeze the FIRST divergence
              d_cmt_q   <= commit_data;
              d_lsu_q   <= lsu_sel_w;
              d_st_q    <= stdat_last_q;
              d_ldea_q  <= ldea_sel_w;
              d_stea_q  <= stea_last_q;
              d_ldexe_q <= ldexe_arr[rob_head];
            end
            if (d_bad_q != 16'hffff) d_bad_q <= d_bad_q + 16'd1;
          end
          // TEST B — THE SUBDIVISION: memory-system value vs what actually got committed
          if ((commit_data != lsu_sel_w) && (d_lsucmt_q != 16'hffff))
            d_lsucmt_q <= d_lsucmt_q + 16'd1;
        end
      end
    end
`endif

`ifdef FWDCAP
    // =================================================================================
    // FWDCAP (2026-08-07, cycle 31) — WHICH SOURCE fed the failing load?
    // Requires FWDWITNESS (ports) + LDDATA (the divergence detector).
    //
    // Cycle 30 proved: the MEMORY SYSTEM returned 0xFFFFFFFFFFFFFFFF (-1) for a correctly
    // addressed load, and commit==lsu on all 107 loads, so the ROB/writeback is EXONERATED.
    // Remaining suspects: store-to-load FORWARDING, or the D-cache/L2/DRAM read.
    //
    //   fwd_hit = 1  => FORWARDING delivered the value. Then read ld_bsel:
    //                     ld_bsel == 0 => the trivially-true hit that STFWD_BSEL_NONZERO had to
    //                                     harden (`(fwd_bsel & 0) == 0`), i.e. a ZERO-BYTE
    //                                     forward — exactly the shape that yields all-ones.
    //                     ld_bsel != 0 => the store queue held the wrong DATA.
    //   fwd_hit = 0  => the CACHE/L2/DRAM returned -1 (stale or poisoned line).
    //
    // Captured at the load's COMPLETION and indexed by lsu_rob_id_mem, then read at that
    // instruction's own commit. CAVEAT stated up front: st_fwd_hit is combinational at the LSU
    // queue head, so sampling it at completion ties it to the completing load but not to a
    // guaranteed cycle — treat a lone fwd_hit bit as corroborating, and let ld_bsel/fwd_bsel
    // carry the weight since those travel with the queue entry.
    //
    // Readout: 0x7C7 = {fwd_hit, 7'd0, fwd_bsel[7:0], ld_bsel[7:0], hits[15:0], nofwd[15:0]}
    // =================================================================================
    logic        fwdhit_arr  [ROB_DEPTH];
    logic [7:0]  fwdbsel_arr [ROB_DEPTH];
    logic [7:0]  ldbsel_arr  [ROB_DEPTH];
    logic        f_hit_q;
    logic [7:0]  f_bsel_q, f_ldbsel_q;
    logic [15:0] f_hits_q, f_nofwd_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int z = 0; z < ROB_DEPTH; z++) begin
          fwdhit_arr[z] <= 1'b0; fwdbsel_arr[z] <= '0; ldbsel_arr[z] <= '0;
        end
        f_hit_q <= 1'b0; f_bsel_q <= '0; f_ldbsel_q <= '0; f_hits_q <= '0; f_nofwd_q <= '0;
      end else begin
        if (lsu_rob_complete_mem) begin
          fwdhit_arr [lsu_rob_id_mem] <= stfw_hit_w;
          fwdbsel_arr[lsu_rob_id_mem] <= stfw_bsel_w;
          ldbsel_arr [lsu_rob_id_mem] <= stfw_ldbsel_w;
        end
        if (rob_head_commit && (commit_exception_pc == pcwit_trig_w) && pcwit_trig_w != 64'd0) begin
          if (f_hits_q != 16'hffff) f_hits_q <= f_hits_q + 16'd1;
          // freeze on the SAME event LDDATA freezes on: the first round-trip divergence
          if ((commit_data != stdat_last_q) && (d_bad_q == 16'd0)) begin
            f_hit_q    <= (lsu_rob_complete_mem && (lsu_rob_id_mem == rob_head))
                          ? stfw_hit_w : fwdhit_arr[rob_head];
            f_bsel_q   <= (lsu_rob_complete_mem && (lsu_rob_id_mem == rob_head))
                          ? stfw_bsel_w : fwdbsel_arr[rob_head];
            f_ldbsel_q <= (lsu_rob_complete_mem && (lsu_rob_id_mem == rob_head))
                          ? stfw_ldbsel_w : ldbsel_arr[rob_head];
          end
          if (!fwdhit_arr[rob_head] && (f_nofwd_q != 16'hffff)) f_nofwd_q <= f_nofwd_q + 16'd1;
        end
      end
    end
`endif

`ifdef STMATCH
    // =================================================================================
    // STMATCH (2026-08-07, cycle 33) — tie the STORE to the SAME INVOCATION as the failing
    // LOAD, by matching on ADDRESS instead of rob_id. Requires LDDATA.
    //
    // WHY: cycle 32 proved the failure is NOT deterministic per bitstream (same bitstream:
    // one boot wedged at 6,964 B in rmqueue_bulk, the next reached 20,600 B and Oopsed
    // elsewhere), so arming a run-specific PHYSICAL ADDRESS is a gamble. And rob_id-indexed
    // store records are the LAST COMMITTED store, which is routinely from a DIFFERENT call
    // (cycle 30/31: the recorded store EA landed in init_stack while the failing frame was
    // elsewhere). Neither keying answers "what did the store to THIS address do?".
    //
    // A tiny address-keyed table does. On every commit of the armed STORE PC, record
    // (EA, data). When the LOAD diverges, search for the entry whose EA equals the LOAD's EA:
    //   found, data == 0      => the store PRESENTED the right address with the right data
    //                            => the write died AFTER the memory port (cache/L2/DRAM).
    //   found, data != 0      => the store carried the wrong DATA.
    //   NOT found             => no store to that address was ever committed => the store was
    //                            LOST or MISDIRECTED before/at commit.
    // 8 entries is ample: the store runs once per call and the load diverges within that call.
    //
    // Readout 0x7C7 = {found, 7'd0, st_hit_data[31:0], st_seen_n[7:0], ld_ea_lo[15:0]}
    // =================================================================================
    localparam int STM_N = 8;
    logic [22:0] stm_ea   [STM_N];
    logic [63:0] stm_data [STM_N];
    logic [2:0]  stm_wr;
    logic        stm_found_q;
    logic [31:0] stm_hitdata_q;
    logic [7:0]  stm_seen_q;
    logic [15:0] stm_ldea_q;
    // combinational search for the load's EA (ldea_sel_w comes from LDDATA)
    logic        stm_hit_c;
    logic [63:0] stm_hitdata_c;
    always_comb begin
      stm_hit_c = 1'b0; stm_hitdata_c = '0;
      for (int q = 0; q < STM_N; q++)
        if (stm_ea[q] == ldea_sel_w) begin stm_hit_c = 1'b1; stm_hitdata_c = stm_data[q]; end
    end
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int q = 0; q < STM_N; q++) begin stm_ea[q] <= '1; stm_data[q] <= '0; end
        stm_wr <= '0; stm_found_q <= 1'b0; stm_hitdata_q <= '0; stm_seen_q <= '0; stm_ldea_q <= '0;
      end else begin
        // record every committed instance of the armed STORE (its OWN EA + data, bypassed)
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          stm_ea  [stm_wr] <= st_same_w ? alu_result_mem[22:0] : mslot_addr[rob_head];
          stm_data[stm_wr] <= st_same_w ? mem_wdata_frw_mem    : stdat64_arr[rob_head];
          stm_wr <= stm_wr + 3'd1;
          if (stm_seen_q != 8'hff) stm_seen_q <= stm_seen_q + 8'd1;
        end
        // on the LOAD's FIRST divergence, look up the store that wrote THIS address
        if (rob_head_commit && (commit_exception_pc == pcwit_trig_w) && pcwit_trig_w != 64'd0
            && (commit_data != stdat_last_q) && (d_bad_q == 16'd0)) begin
          stm_found_q   <= stm_hit_c;
          stm_hitdata_q <= stm_hitdata_c[31:0];
          stm_ldea_q    <= ldea_sel_w[15:0];
        end
      end
    end
`endif

`ifdef TRIADDR
    // =================================================================================
    // TRIADDR (2026-08-07, cycle 35) — WHICH SIDE is misdirected: the store or the load?
    // Requires LDDATA + MEMSLOT.
    //
    // Cycle 33: the failing load's EA matched NONE of 88 committed stores. Two readings
    // survive — the STORE was misdirected, or the LOAD was (self-consistently computed from a
    // WRONG BASE; cycle 29 proved internal consistency, which does NOT prove the base is the
    // right frame's). Picking one without evidence is exactly what made cycles 26-28
    // retractable.
    //
    // THE TEST: three addresses, all derived from the SAME `s0` inside ONE call —
    //   base_load  = EA(ld  a5,-136(s0)) + 136     <- armed on 0x7C8
    //   base_store = EA(sd  a5,-136(s0)) + 136     <- armed on 0x7D7
    //   base_ctrl  = EA(sd  a5,-208(s0)) + 208     <- armed on 0x7D0
    // TWO WILL AGREE; THE ODD ONE OUT IS THE CORRUPTED SIDE. No frame assumption, no reliance
    // on `fp`-at-halt (which is the trap context, not the function's frame).
    //
    // The control store's EA is rob_id-indexed with a same-cycle bypass, exactly like the
    // failing store's — "last seen at MEM" would re-introduce the instance aliasing that
    // invalidated cycles 26/27.
    //
    // Readout 0x7C7 = {ld[20:0], st[20:0], ct[20:0], 1'b0}   (= 64 bits EXACTLY; 21 bits
    // spans 2 MB, far more than any frame delta)
    // =================================================================================
    logic [22:0] ctslot_addr [ROB_DEPTH];
    logic [22:0] ct_ea_last_q, st_ea_last_q;
    logic [20:0] ta_ld_q, ta_st_q, ta_ct_q;
    wire ct_same_w = (current_pc_mem == stw_addr_w) && (stw_addr_w != 64'd0)
                     && (rob_id_mem == rob_head);
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int y = 0; y < ROB_DEPTH; y++) ctslot_addr[y] <= '0;
        ct_ea_last_q <= '0; st_ea_last_q <= '0;
        ta_ld_q <= '0; ta_st_q <= '0; ta_ct_q <= '0;
      end else begin
        if ((current_pc_mem == stw_addr_w) && stw_addr_w != 64'd0)
          ctslot_addr[rob_id_mem] <= alu_result_mem[22:0];
        if (rob_head_commit && (commit_exception_pc == stw_addr_w) && stw_addr_w != 64'd0)
          ct_ea_last_q <= ct_same_w ? alu_result_mem[22:0] : ctslot_addr[rob_head];
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0)
          st_ea_last_q <= st_same_w ? alu_result_mem[22:0] : mslot_addr[rob_head];
        if (rob_head_commit && (commit_exception_pc == pcwit_trig_w) && pcwit_trig_w != 64'd0
            && (commit_data != stdat_last_q) && (d_bad_q == 16'd0)) begin
          ta_ld_q <= ldea_sel_w[20:0];
          ta_st_q <= st_ea_last_q[20:0];
          ta_ct_q <= ct_ea_last_q[20:0];
        end
      end
    end
`endif

`ifdef RS1SRC
    // =================================================================================
    // RS1SRC (2026-08-08, cycle 36) — WHERE does the failing store's wrong base come from?
    // Requires LDDATA.
    //
    // Cycle 35 proved the FAILING STORE is misdirected: load and CONTROL store agree on base
    // 0x003850, the failing store used 0x003AE0 (+0x290). The two stores are 8 BYTES APART
    // (consecutive instructions, same architectural s0) — one right, one wrong. So capture the
    // rs1 SOURCE for BOTH at their OWN ID stage, rob_id-indexed, and compare in one boot.
    //
    // Payload (32b): {forward_rd1_id[2:0], rst_rs1_valid, rs1_rob_id[4:0], reg_rdata1_id[22:0]}
    //   sel 0 + rst_valid=1 -> REGISTER FILE supplied it
    //   sel 1/2/3           -> EXE/MEM/WB forward (the selector names the stage)
    //   sel 4               -> ROB read `rob_rs1_data` — `rob.sv:723` has NO GENERATION COMPARE
    //                          on that read, a recycled-slot hazard already on the list.
    //
    // Sampled in the ID STAGE (v3 lesson: ID-stage controls sampled at the MEM cycle describe a
    // YOUNGER instruction) and rob_id-indexed with a same-cycle bypass (cycles 26/27 lesson:
    // promote-at-commit keys a PC, not an instruction).
    //
    // ⚠ Cycle 26 measured this payload as sel=0/rst_valid=1/value CORRECT — but PC-keyed and
    // aliased, so it CANNOT be cited. This redoes it instance-exactly:
    //   ID correct for the committing instance  => corruption is AFTER ID (id_exe / exe_mem)
    //   ID already wrong                        => corruption is UPSTREAM in rs1 delivery
    //
    // Readout 0x7C7 = {store_payload[31:0], ctrl_payload[31:0]}  (= 64 bits EXACTLY)
    // =================================================================================
    logic [31:0] rs1_st_arr [ROB_DEPTH];
    logic [31:0] rs1_ct_arr [ROB_DEPTH];
    logic [31:0] rs1_st_last_q, rs1_ct_last_q, rs1_st_q, rs1_ct_q;
    wire [31:0]  rs1_pay_w = { forward_rd1_id, rst_rs1_valid, rs1_rob_id[4:0], reg_rdata1_id[22:0] };
    wire st_id_same_w = (current_pc_id == bp_val_w)   && (bp_val_w   != 64'd0) && (rob_id_id == rob_head);
    wire ct_id_same_w = (current_pc_id == stw_addr_w) && (stw_addr_w != 64'd0) && (rob_id_id == rob_head);
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int v = 0; v < ROB_DEPTH; v++) begin rs1_st_arr[v] <= '0; rs1_ct_arr[v] <= '0; end
        rs1_st_last_q <= '0; rs1_ct_last_q <= '0; rs1_st_q <= '0; rs1_ct_q <= '0;
      end else begin
        if ((current_pc_id == bp_val_w)   && bp_val_w   != 64'd0) rs1_st_arr[rob_id_id] <= rs1_pay_w;
        if ((current_pc_id == stw_addr_w) && stw_addr_w != 64'd0) rs1_ct_arr[rob_id_id] <= rs1_pay_w;
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0)
          rs1_st_last_q <= st_id_same_w ? rs1_pay_w : rs1_st_arr[rob_head];
        if (rob_head_commit && (commit_exception_pc == stw_addr_w) && stw_addr_w != 64'd0)
          rs1_ct_last_q <= ct_id_same_w ? rs1_pay_w : rs1_ct_arr[rob_head];
        if (rob_head_commit && (commit_exception_pc == pcwit_trig_w) && pcwit_trig_w != 64'd0
            && (commit_data != stdat_last_q) && (d_bad_q == 16'd0)) begin
          rs1_st_q <= rs1_st_last_q;
          rs1_ct_q <= rs1_ct_last_q;
        end
      end
    end
`endif

`ifdef EXECAP
    // =================================================================================
    // EXECAP (2026-08-08, cycle 37) — close the last window: is the base correct at EXE?
    // Requires MEMSLOT (which already captures both signals rob_id-indexed) + LDDATA.
    //
    // Cycle 36 proved the base is CORRECT AT ID (sel=0 REGFILE, value 0x603850, identical to
    // the known-good control store) yet the memory port sees 0x003AE0 (+0x290). So the
    // corruption is AFTER ID. Between ID and the memory port there is only:
    //   id_exe latch -> reg_rdata1_exe (== alu_op1_exe, a bare passthrough) -> ALU -> exe_mem
    // MEMSLOT already records `mslot_exe[rob_id_exe] = reg_rdata1_exe` and
    // `mslot_addr[rob_id_mem] = alu_result_mem`. What it LACKED was a same-cycle bypass, which
    // is why cycle 29's ms_bad read all-zero reset values and was VOID.
    //
    // Test, on the store's OWN commit, with the bypass:
    //     (its own alu_result_mem + 136)  ==  (its own reg_rdata1_exe) ?
    //   equal    => EXE is correct and the ALU/address is correct => the wrong base appears
    //               only at the memory port => attack the exe_mem->memory-port path
    //   differ   => EXE base and the issued address disagree => the ALU or the exe_mem capture
    //   exe wrong vs the known-good 0x603850 => the id_exe LATCH itself dropped it
    //
    // Readout 0x7C7 = {exe[22:0], alu[22:0], bad[8:0], hits[8:0]}  (= 64 bits EXACTLY)
    // =================================================================================
    logic [22:0] ec_exe_q, ec_alu_q;
    logic [8:0]  ec_bad_q, ec_hits_q;
    wire ec_exe_same_w = (current_pc_exe == bp_val_w) && (bp_val_w != 64'd0) && (rob_id_exe == rob_head);
    wire [22:0] ec_exe_sel_w = ec_exe_same_w ? reg_rdata1_exe[22:0] : mslot_exe [rob_head];
    wire [22:0] ec_alu_sel_w = st_same_w     ? alu_result_mem[22:0] : mslot_addr[rob_head];
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        ec_exe_q <= '0; ec_alu_q <= '0; ec_bad_q <= '0; ec_hits_q <= '0;
      end else if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
        if (ec_hits_q != 9'h1ff) ec_hits_q <= ec_hits_q + 9'd1;
        if ((ec_alu_sel_w + 23'd136) != ec_exe_sel_w) begin
          if (ec_bad_q == 9'd0) begin        // freeze the FIRST disagreement
            ec_exe_q <= ec_exe_sel_w;
            ec_alu_q <= ec_alu_sel_w;
          end
          if (ec_bad_q != 9'h1ff) ec_bad_q <= ec_bad_q + 9'd1;
        end
      end
    end
`endif

`ifdef IDXFER
    // =================================================================================
    // IDXFER (2026-08-08, cycle 38) — WHY does the id_exe latch not take the correct value?
    // Requires LDDATA.
    //
    // Cycle 37 closed the bracket: base CORRECT at ID (0x603850) and WRONG at EXE (0x603AE0,
    // exactly the value cycle 35 saw at the memory port). `n_bit_reg_wclr` (lib.sv:229) gives
    // `clear` PRIORITY over `wen` and zeroes the WHOLE register, so a cleared bubble carries
    // reg_rdata1 = 0 — NOT a neighbouring frame's s0. Therefore the register HELD:
    // en = 0 AND clr = 0 on the cycle the store should have transferred.
    //
    // This captures, at the store's OWN ID cycle (rob_id-indexed), the transfer control state:
    //   {reg_rdata1_id[22:0], id_exe_reg_en, id_exe_reg_clr, if_id_reg_en, rob_stall_id,
    //    lsu_stall, icache_stall, mul_hazard, div_conflict, atomic_unit_stall}
    // and separately the value the register ACTUALLY holds one cycle later, so the capture
    // cycle and its outcome can be compared directly.
    //
    // Readout 0x7C7 = {idv[22:0], ctl[8:0], exev[22:0], bad[5:0], hits[3:0]} = 64 bits EXACTLY
    // =================================================================================
    logic [22:0] ix_idv_arr [ROB_DEPTH];
    logic [8:0]  ix_ctl_arr [ROB_DEPTH];
    logic [22:0] ix_idv_q, ix_exev_q;
    logic [8:0]  ix_ctl_q;
    logic [5:0]  ix_bad_q;
    logic [3:0]  ix_hits_q;
    // NOTE: icache_stall / mul_hazard / div_conflict are not visible at data_path scope
    // (pipeline_controller-internal). Use the signals that ARE, and pad — a witness must never
    // reference a name it cannot see; the 70/70 compile is the gate that catches it.
    wire [8:0] ix_ctl_w = { id_exe_reg_en, id_exe_reg_clr, if_id_reg_en, rob_stall_id,
                            lsu_stall, atomic_unit_stall, trap, trap_ret_mem, exe_mem_reg_en };
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int w = 0; w < ROB_DEPTH; w++) begin ix_idv_arr[w] <= '0; ix_ctl_arr[w] <= '0; end
        ix_idv_q <= '0; ix_exev_q <= '0; ix_ctl_q <= '0; ix_bad_q <= '0; ix_hits_q <= '0;
      end else begin
        if ((current_pc_id == bp_val_w) && bp_val_w != 64'd0) begin
          ix_idv_arr[rob_id_id] <= reg_rdata1_id[22:0];
          ix_ctl_arr[rob_id_id] <= ix_ctl_w;
        end
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          if (ix_hits_q != 4'hf) ix_hits_q <= ix_hits_q + 4'd1;
          // the transfer FAILED iff the value that reached EXE differs from the one at ID
          if (mslot_exe[rob_head] != ix_idv_arr[rob_head]) begin
            if (ix_bad_q == 6'd0) begin
              ix_idv_q  <= ix_idv_arr[rob_head];
              ix_exev_q <= mslot_exe [rob_head];
              ix_ctl_q  <= ix_ctl_arr[rob_head];
            end
            if (ix_bad_q != 6'h3f) ix_bad_q <= ix_bad_q + 6'd1;
          end
        end
      end
    end
`endif

`ifdef WAYCMP
    // =================================================================================
    // WAYCMP (2026-08-08, cycle 46) — does the STORE write one way while the LOAD reads
    // another? The documented false-alias hazard, tested directly for the first time.
    //
    // WHY. c44 exonerated the whole core (store healthy end-to-end AND same base as the load),
    // c45 showed data-RAM writes DO follow the store. What remains is the hazard named in
    // l2_cache_core_vipt.sv:1378 and redirected to the ACTIVE CVW D-cache: "a wrong-way tag write
    // installs a FALSE ALIAS so a later read hits the stale way". It has never been testable
    // because every existing tap is ANY-WAY (cache.sv:66: "at line granularity (any-way) since
    // the taps are per-cache").
    //
    // NO NEW PORTS ANYWHERE. dbg_dw_state was DEAD -- tied 4'd0 with "CVW has no l2 FSM state_q
    // equivalent" -- yet already routed to data_path, and NUMWAYS is exactly 4. It now carries
    // the one-hot HitWay. A store that HITS writes the way HitWay selects, so sampling it at the
    // store's access and again at the load's access is the direct comparison.
    //
    // ⚠ FIXES MY OWN c45 FLAW: there I made the capture registers GLOBAL and never cleared them
    // per instance, so they accumulated across every store and no write was attributable to the
    // armed one. Here every sample is rob_id-INDEXED, and the store/load pair is bound by
    // IN-ORDER COMMIT exactly as in c44 (the store's PC precedes the load's in the same block).
    //
    // nst/nld are PER-ARM POSITIVE CONTROLS -- either ==0 => VOID, never "clean".
    //
    // Readout 0x7C7 = {st_way[3:0], ld_way[3:0], st_set[15:0], ld_set[15:0],
    //                  nst[3:0], nld[3:0], bad[3:0], hits[3:0], st_hit, ld_hit, 6'b0}
    // =================================================================================
    logic [3:0]  wc_stway_arr [ROB_DEPTH];
    logic [3:0]  wc_ldway_arr [ROB_DEPTH];
    logic [15:0] wc_stset_arr [ROB_DEPTH];
    logic [15:0] wc_ldset_arr [ROB_DEPTH];
    logic        wc_sthit_arr [ROB_DEPTH];
    logic        wc_ldhit_arr [ROB_DEPTH];
    logic [3:0]  wc_stway_last_q; logic [15:0] wc_stset_last_q; logic wc_sthit_last_q;
    logic        wc_stseen_q;
    logic [3:0]  wc_stway_q, wc_ldway_q;
    logic [15:0] wc_stset_q, wc_ldset_q;
    logic        wc_sthit_q, wc_ldhit_q;
    logic [3:0]  wc_nst_q, wc_nld_q, wc_bad_q, wc_hits_q;

    wire wc_st_acc_w = (current_pc_mem == bp_val_w)     && (bp_val_w     != 64'd0) && mem_write_mem;
    wire wc_ld_acc_w = (current_pc_mem == pcwit_trig_w) && (pcwit_trig_w != 64'd0);

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int k = 0; k < ROB_DEPTH; k++) begin
          wc_stway_arr[k] <= '0; wc_ldway_arr[k] <= '0;
          wc_stset_arr[k] <= '0; wc_ldset_arr[k] <= '0;
          wc_sthit_arr[k] <= 1'b0; wc_ldhit_arr[k] <= 1'b0;
        end
        wc_stway_last_q <= '0; wc_stset_last_q <= '0; wc_sthit_last_q <= 1'b0; wc_stseen_q <= 1'b0;
        wc_stway_q <= '0; wc_ldway_q <= '0; wc_stset_q <= '0; wc_ldset_q <= '0;
        wc_sthit_q <= 1'b0; wc_ldhit_q <= 1'b0;
        wc_nst_q <= '0; wc_nld_q <= '0; wc_bad_q <= '0; wc_hits_q <= '0;
      end else begin
        if (wc_st_acc_w) begin
          wc_stway_arr[rob_id_mem] <= dbg_dw_state;   // one-hot HitWay at the STORE's access
          wc_stset_arr[rob_id_mem] <= dbg_dw_addr;
          wc_sthit_arr[rob_id_mem] <= (dbg_dw_state != 4'd0);
        end
        if (wc_ld_acc_w) begin
          wc_ldway_arr[rob_id_mem] <= dbg_dw_state;   // ...and at the LOAD's access
          wc_ldset_arr[rob_id_mem] <= dbg_dw_addr;
          wc_ldhit_arr[rob_id_mem] <= (dbg_dw_state != 4'd0);
        end
        // in-order commit: the store retires first within an iteration -> stage it for the load
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          wc_stway_last_q <= wc_stway_arr[rob_head];
          wc_stset_last_q <= wc_stset_arr[rob_head];
          wc_sthit_last_q <= wc_sthit_arr[rob_head];
          wc_stseen_q     <= 1'b1;
          if (wc_nst_q != 4'hf) wc_nst_q <= wc_nst_q + 4'd1;
        end
        if (rob_head_commit && (commit_exception_pc == pcwit_trig_w) && pcwit_trig_w != 64'd0) begin
          if (wc_nld_q  != 4'hf) wc_nld_q  <= wc_nld_q  + 4'd1;
          if (wc_hits_q != 4'hf) wc_hits_q <= wc_hits_q + 4'd1;
          // SAME SET but DIFFERENT WAY is the false alias. Judge only when both sides hit.
          if (wc_stseen_q && wc_sthit_last_q && wc_ldhit_arr[rob_head]
              && (wc_stset_last_q == wc_ldset_arr[rob_head])
              && (wc_stway_last_q != wc_ldway_arr[rob_head])) begin
            if (wc_bad_q == 4'd0) begin
              wc_stway_q <= wc_stway_last_q; wc_ldway_q <= wc_ldway_arr[rob_head];
              wc_stset_q <= wc_stset_last_q; wc_ldset_q <= wc_ldset_arr[rob_head];
              wc_sthit_q <= wc_sthit_last_q; wc_ldhit_q <= wc_ldhit_arr[rob_head];
            end
            if (wc_bad_q != 4'hf) wc_bad_q <= wc_bad_q + 4'd1;
          end
        end
      end
    end
`endif

`ifdef L1WCAP
    // =================================================================================
    // L1WCAP (2026-08-08, cycle 45) — does the failing store's write ever reach the L1
    // D-cache DATA RAM?
    //
    // WHY HERE. Cycle 44 completed a single-boot, instance-bound chain that exonerates the whole
    // core: operand stable at ID (c39) -> unchanged through id_exe (c38) -> base == control
    // store's (c40) -> AGU add correct (c40) -> address correct and stable across all 3 MEM
    // presentations with data 0 (c42) -> leaves the committed queue with bsel=0xFF (c43) -> and
    // the LOAD uses the SAME BASE (c44). The store is healthy and correctly addressed, yet the
    // load returns the PRIOR CONTENTS. So the defect is in the memory system.
    //
    // NO INTERFACE CHANGE NEEDED (corrected 2026-08-08): the "CVW cache is a debug black box"
    // claim is STALE for this path. cvw_cache_wrap.sv:398 drives dbg_dw_we/addr/lane/data FOR
    // REAL from the cache's data-RAM write port under `STWCAP`, and they are already routed to
    // data_path scope. STWCAP was merely dropped from the wrapper for congestion.
    //
    // WHAT IT MEASURES. On the armed store's MEM presentation, open a 32-cycle window and record
    // the FIRST data-RAM write in it: its set, word-lane, and low 32 bits of data, plus how many
    // writes occurred. Deliberately window-based rather than deriving set/lane from the EA — that
    // derivation needs exact cache geometry and would be a silent mis-decode if I got it wrong.
    //   nwe==0            -> NO array write followed the store at all: the write never reached
    //                        the L1 data RAM. seen is the positive control and is ALSO the
    //                        finding, so the freeze is NOT gated on it.
    //   nwe>0, data!=0    -> a write happened but carried the WRONG DATA.
    //   nwe>0, data==0    -> the store's data DID reach the array => the loss is the WAY/tag
    //                        select (a later read hits a stale way) or the writeback path.
    //                        Note the WAY is not exported (dbg_ramw_lane is the word offset
    //                        within the line, cache.sv:206), so a way-select fault would need a
    //                        further export.
    //
    // Readout 0x7C7 = {set[15:0], data[31:0], lane[1:0], nwe[3:0], seen, bad[2:0], hits[2:0],
    //                  3'b0} = 16+32+2+4+1+3+3+3 = 64 EXACTLY (first draft was 62; the checker
    //                  caught it — the FOURTH width error that tool has intercepted today).
    // =================================================================================
    logic [15:0] lw_set_q;
    logic [31:0] lw_data_q;
    logic [1:0]  lw_lane_q;
    logic [3:0]  lw_nwe_q;
    logic        lw_seen_q;
    logic [2:0]  lw_bad_q, lw_hits_q;
    logic [5:0]  lw_win_q;        // countdown window after the store presents at MEM
    logic        lw_got_q;        // captured the FIRST write in this window

    wire lw_trigger_w = (current_pc_mem == bp_val_w) && (bp_val_w != 64'd0) && mem_write_mem;

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        lw_set_q <= '0; lw_data_q <= '0; lw_lane_q <= '0; lw_nwe_q <= '0;
        lw_seen_q <= 1'b0; lw_bad_q <= '0; lw_hits_q <= '0; lw_win_q <= '0; lw_got_q <= 1'b0;
      end else begin
        if (lw_trigger_w) begin
          lw_win_q <= 6'd32; lw_got_q <= 1'b0;      // (re)open the window on each presentation
        end else if (lw_win_q != 6'd0) begin
          lw_win_q <= lw_win_q - 6'd1;
        end
        if ((lw_win_q != 6'd0) && dbg_dw_we) begin
          if (lw_nwe_q != 4'hf) lw_nwe_q <= lw_nwe_q + 4'd1;
          if (!lw_got_q) begin
            lw_got_q  <= 1'b1;
            lw_set_q  <= dbg_dw_addr;
            lw_lane_q <= dbg_dw_lane;
            lw_data_q <= dbg_dw_data[31:0];
            lw_seen_q <= 1'b1;
          end
        end
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          if (lw_hits_q != 3'h7) lw_hits_q <= lw_hits_q + 3'd1;
          // nwe==0 IS the finding, so count it as bad rather than skipping the instance
          if ((lw_nwe_q == 4'd0) || (lw_data_q != 32'd0))
            if (lw_bad_q != 3'h7) lw_bad_q <= lw_bad_q + 3'd1;
        end
      end
    end
`endif

`ifdef BASECMP2
    // =================================================================================
    // BASECMP2 (2026-08-08, cycle 44) — the WITHIN-BOOT, instance-bound base comparison
    // that every cross-boot inference has been standing in for.
    //
    // THREE MEASUREMENTS DISAGREE, AND EACH CAME FROM A DIFFERENT BOOT of a
    // non-deterministic fault:
    //   c33 STMATCH : "the load's address matched NO committed store"
    //   c35 TRIADDR : "the failing store's base is +0x290 vs the load and the control store"
    //   c40/c42     : the store's base EQUALS the control store's, and its address is stable
    //                 and self-consistent across all 3 MEM presentations
    // Only a single-boot, rob_id-bound measurement can adjudicate. `sd a5,-136(s0)` at
    // 0x8017bcbc and `ld a5,-136(s0)` at 0x8017bd50 use THE SAME REGISTER and THE SAME OFFSET,
    // so their bases MUST be equal. c29 already showed the LOAD is self-consistent (its own
    // EA+136 == its own EXE base), so if the bases differ, the odd one out names which side is
    // misdirected — with no cross-boot inference anywhere in the chain.
    //
    // THE BINDING IS SOUND BECAUSE COMMIT IS IN-ORDER. The store (PC 0x...bcbc) is earlier in
    // the same basic block than the load (PC 0x...bd50), so within one loop iteration the store
    // ALWAYS commits first. Latching "the most recently committed store base" at the load's
    // commit therefore pairs them within the SAME iteration — this is exactly the binding
    // cycle 30 could not justify ("stea_last_q may be cross-call stale") and that in-order
    // commit does justify.
    //
    // nst/nld are PER-ARM POSITIVE CONTROLS. Either == 0 => VOID, never "clean".
    //
    // Readout 0x7C7 = {st_base[23:0], ld_base[23:0], nst[3:0], nld[3:0], bad[3:0], hits[3:0]}
    //                 = 24+24+4+4+4+4 = 64 EXACTLY.
    // =================================================================================
    logic [23:0] b2_st_arr [ROB_DEPTH];
    logic [23:0] b2_ld_arr [ROB_DEPTH];
    logic [23:0] b2_st_last_q;          // most recent COMMITTED store base (in-order => same iter)
    logic        b2_st_seen_q;
    logic [23:0] b2_st_q, b2_ld_q;
    logic [3:0]  b2_nst_q, b2_nld_q, b2_bad_q, b2_hits_q;

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int y = 0; y < ROB_DEPTH; y++) begin b2_st_arr[y] <= '0; b2_ld_arr[y] <= '0; end
        b2_st_last_q <= '0; b2_st_seen_q <= 1'b0;
        b2_st_q <= '0; b2_ld_q <= '0;
        b2_nst_q <= '0; b2_nld_q <= '0; b2_bad_q <= '0; b2_hits_q <= '0;
      end else begin
        // EXE-stage base of each instruction, rob_id-bound
        if ((current_pc_exe == bp_val_w)     && bp_val_w     != 64'd0)
          b2_st_arr[rob_id_exe] <= reg_rdata1_exe[23:0];
        if ((current_pc_exe == pcwit_trig_w) && pcwit_trig_w != 64'd0)
          b2_ld_arr[rob_id_exe] <= reg_rdata1_exe[23:0];

        // the STORE commits first (in-order) -> stage its base for the load in this iteration
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          b2_st_last_q <= b2_st_arr[rob_head];
          b2_st_seen_q <= 1'b1;
          if (b2_nst_q != 4'hf) b2_nst_q <= b2_nst_q + 4'd1;
        end

        // the LOAD commits second -> compare against the store from the SAME iteration
        if (rob_head_commit && (commit_exception_pc == pcwit_trig_w) && pcwit_trig_w != 64'd0) begin
          if (b2_nld_q != 4'hf) b2_nld_q <= b2_nld_q + 4'd1;
          if (b2_hits_q != 4'hf) b2_hits_q <= b2_hits_q + 4'd1;
          if (b2_st_seen_q && (b2_ld_arr[rob_head] != b2_st_last_q)) begin
            if (b2_bad_q == 4'd0) begin
              b2_st_q <= b2_st_last_q;
              b2_ld_q <= b2_ld_arr[rob_head];
            end
            if (b2_bad_q != 4'hf) b2_bad_q <= b2_bad_q + 4'd1;
          end
        end
      end
    end
`endif

`ifdef STQOUT
    // =================================================================================
    // STQOUT (2026-08-08, cycle 43) — did the store ever LEAVE the committed queue, and
    // with what BYTE SELECT?
    //
    // WHY NOW. Cycle 42 settled the address side with a real positive control: npres=3
    // presentations, all carrying the SAME address, store data 0 — and the load still read back
    // -1. So the store is correct everywhere still observable and THE WRITE IS LOST AFTER THE
    // MEMORY PORT. The far side was unreachable from data_path scope, so cycle 43 exports it
    // (pure observability, no functional change; see the STQOUT block in lsu.sv).
    //
    // THE DECISIVE FIELDS, all bound to the failing store's rob_id in ONE boot:
    //   seen   : did st_comm_rob_id_o ever equal this rob_id while st_has_entry was HIGH —
    //            i.e. did the instance reach the COMMITTED queue and get presented to the bus?
    //            seen==0 => it never left; the loss is the comp_q->comm_q handoff or the drain.
    //   bsel   : the BYTE SELECT at that moment. bsel==0 => the store issues but writes ZERO
    //            BYTES: it would land nothing while looking perfectly healthy at every address
    //            stage, which is exactly the observed symptom. THIS IS THE LEADING HYPOTHESIS
    //            AND IT HAS NEVER BEEN MEASURED — the whole point of this cycle.
    //   why    : st_blk_why[6:0], the existing "which gate refused the store" code.
    //   nseen  : appearance COUNT = the MANDATORY POSITIVE CONTROL. nseen==0 makes the readout
    //            VOID, never "clean" (the trap cycle 41 escaped only by borrowing STWATCH's
    //            counter, and that cycle 42 fixed by carrying npres).
    //
    // Readout 0x7C7 = {addr[22:0], data[15:0], bsel[7:0], why[6:0], nseen[3:0], bad[2:0],
    //                  hits[2:0]} = 23+16+8+7+4+3+3 = 64 EXACTLY.
    // (first written as addr[18:0] = 60 bits; check_concat_width.py caught it -- THIRD time that
    //  tool has caught a width error that would have shifted every upper field.)
    // =================================================================================
    logic [22:0] sq_addr_arr [ROB_DEPTH];
    logic [15:0] sq_data_arr [ROB_DEPTH];
    logic [7:0]  sq_bsel_arr [ROB_DEPTH];
    logic [6:0]  sq_why_arr  [ROB_DEPTH];
    logic [3:0]  sq_nseen_arr[ROB_DEPTH];
    logic [22:0] sq_addr_q;
    logic [15:0] sq_data_q;
    logic [7:0]  sq_bsel_q;
    logic [6:0]  sq_why_q;
    logic [3:0]  sq_nseen_q;
    logic [2:0]  sq_bad_q, sq_hits_q;

    // the instance is AT the committed-queue head AND the queue is actually presenting
    wire sq_at_head_w = stq_has_entry_w && (st_comm_rob_id_o == rob_id_mem);

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int z = 0; z < ROB_DEPTH; z++) begin
          sq_addr_arr[z] <= '0; sq_data_arr[z] <= '0; sq_bsel_arr[z] <= '0;
          sq_why_arr[z]  <= '0; sq_nseen_arr[z] <= '0;
        end
        sq_addr_q <= '0; sq_data_q <= '0; sq_bsel_q <= '0; sq_why_q <= '0;
        sq_nseen_q <= '0; sq_bad_q <= '0; sq_hits_q <= '0;
      end else begin
        if (sq_at_head_w) begin
          sq_addr_arr[st_comm_rob_id_o] <= stq_addr_w[22:0];
          sq_data_arr[st_comm_rob_id_o] <= stq_data_w[15:0];
          sq_bsel_arr[st_comm_rob_id_o] <= stq_bsel_w;
          sq_why_arr [st_comm_rob_id_o] <= st_blk_why;
          if (sq_nseen_arr[st_comm_rob_id_o] != 4'hf)
            sq_nseen_arr[st_comm_rob_id_o] <= sq_nseen_arr[st_comm_rob_id_o] + 4'd1;
        end
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          if (sq_hits_q != 3'h7) sq_hits_q <= sq_hits_q + 3'd1;
          if (sq_bad_q == 3'd0) begin      // freeze the FIRST committed instance unconditionally:
            sq_addr_q  <= sq_addr_arr [rob_head];   // nseen==0 is itself the finding, so this
            sq_data_q  <= sq_data_arr [rob_head];   // must NOT be gated on having been seen
            sq_bsel_q  <= sq_bsel_arr [rob_head];
            sq_why_q   <= sq_why_arr  [rob_head];
            sq_nseen_q <= sq_nseen_arr[rob_head];
          end
          if ((sq_nseen_arr[rob_head] == 4'd0) || (sq_bsel_arr[rob_head] == 8'd0))
            if (sq_bad_q != 3'h7) sq_bad_q <= sq_bad_q + 3'd1;
          sq_nseen_arr[rob_head] <= 4'd0;   // retire the instance
        end
      end
    end
`endif

`ifdef STPRES
    // =================================================================================
    // STPRES (2026-08-08, cycle 42) — a store presents at MEM ~3 TIMES. Which one lands?
    //
    // WHY. STWATCH_CADDR's own note records "390 MEM occurrences vs 130 commits (exactly 3x)
    // for the store under test", and cycle 41 measured matches=390 on this very boot. So each
    // store instance presents at MEM about three times (speculative issue + replays). That makes
    // both previous port measurements inconclusive by construction:
    //     cycle 40 OVERWROTE every presentation  -> kept the LAST  -> read 0x00000 (an idle cycle)
    //     cycle 41 latched the FIRST presentation -> read CLEAN
    // Neither settles it, because a first presentation can be correct while a later replay
    // carries a different address, and it is the replay that reaches memory.
    //
    // FIX: capture the FIRST and the LAST valid presentation per rob_id, plus how many there
    // were, plus the store DATA. Same first/last construction that made IDSTAB readable.
    //   first != last            -> the address CHANGES across replays; the landed one is LAST
    //   first == last, data != 0 -> address stable, but the wrong DATA is presented
    //   first == last, data == 0 -> address AND data correct at the port
    //                               => the write is lost AFTER the port (comp_q/comm_q/L1/L2),
    //                                  which is cycle 31's "THE STORE IS LOST" line, reopened
    //                                  by cycle 41 (csr1993=csr1994=0xffffffff8017d904, the
    //                                  saved ra, read back at a correctly-addressed slot).
    //
    // POSITIVE CONTROL IS MANDATORY (cycle 41's near miss: `bad=0` was only interpretable
    // because STWATCH's independent counter proved the construction fires). `npres` IS that
    // control: npres==0 means the MEM arm never fired and the whole readout is VOID, not clean.
    //
    // Readout 0x7C7 = {first[18:0], last[18:0], stdata[15:0], npres[3:0], bad[2:0], hits[2:0]}
    //                 = 19+19+16+4+3+3 = 64 EXACTLY.
    // =================================================================================
    logic [18:0] sp_first_arr [ROB_DEPTH];
    logic [18:0] sp_last_arr  [ROB_DEPTH];
    logic [15:0] sp_data_arr  [ROB_DEPTH];
    logic [3:0]  sp_npres_arr [ROB_DEPTH];
    logic [18:0] sp_first_q, sp_last_q;
    logic [15:0] sp_data_q;
    logic [3:0]  sp_npres_q;
    logic [2:0]  sp_bad_q, sp_hits_q;

    wire sp_pres_w = (current_pc_mem == bp_val_w) && (bp_val_w != 64'd0) && mem_write_mem;

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int q = 0; q < ROB_DEPTH; q++) begin
          sp_first_arr[q] <= '0; sp_last_arr[q] <= '0;
          sp_data_arr[q]  <= '0; sp_npres_arr[q] <= '0;
        end
        sp_first_q <= '0; sp_last_q <= '0; sp_data_q <= '0;
        sp_npres_q <= '0; sp_bad_q <= '0; sp_hits_q <= '0;
      end else begin
        if (sp_pres_w) begin
          if (sp_npres_arr[rob_id_mem] == 4'd0) sp_first_arr[rob_id_mem] <= mem_addr_mem[18:0];
          sp_last_arr[rob_id_mem] <= mem_addr_mem[18:0];          // overwrite => LAST
          sp_data_arr[rob_id_mem] <= rdata2_frw_mem[15:0];        // what the store is writing
          if (sp_npres_arr[rob_id_mem] != 4'hf)
            sp_npres_arr[rob_id_mem] <= sp_npres_arr[rob_id_mem] + 4'd1;
        end
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          if (sp_hits_q != 3'h7) sp_hits_q <= sp_hits_q + 3'd1;
          // judge ONLY instances the MEM arm actually saw; npres==0 is VOID, never "clean"
          if (sp_npres_arr[rob_head] != 4'd0) begin
            if (sp_bad_q == 3'd0) begin
              sp_first_q <= sp_first_arr[rob_head];
              sp_last_q  <= sp_last_arr [rob_head];
              sp_data_q  <= sp_data_arr [rob_head];
              sp_npres_q <= sp_npres_arr[rob_head];
            end
            if ((sp_first_arr[rob_head] != sp_last_arr[rob_head]) || (sp_data_arr[rob_head] != 16'd0))
              if (sp_bad_q != 3'h7) sp_bad_q <= sp_bad_q + 3'd1;
          end
          sp_npres_arr[rob_head] <= 4'd0;   // retire the instance
        end
      end
    end
`endif

`ifdef AGUCAP
    // =================================================================================
    // AGUCAP (2026-08-08, cycle 40) — close the ONLY gap left, in ONE boot.
    //
    // WHY. Two measurements are valid because each was taken WITHIN a single boot:
    //   c38: ID-last operand == EXE operand for the same rob_id  (bad=0 while datbad=2)
    //   c35: memory-port bases -> load 0x003850, ctrl 0x003850, FAILING STORE 0x003AE0
    // So the operand survives ID->EXE intact yet the port sees a base +0x290 wrong. The
    // corruption must be in EXE-operand -> AGU add -> exe_mem -> memory port. Cycle 37 left
    // exactly that field VOID (alu_result_mem read 0x000000 = an unwritten array entry).
    //
    // ⚠ c37's headline ("the id_exe latch is the defect") came from comparing c36's ID to
    // c37's EXE across DIFFERENT BOOTS, which is invalid for a ~1-in-2 non-deterministic
    // fault. This instrument takes all three points in ONE boot, rob_id-indexed, so no
    // cross-boot inference is needed.
    //
    // THE INVARIANT: for `sd a5,-136(s0)`,  alu_result_exe == reg_rdata1_exe - 136,  and
    // mem_addr_mem == alu_result_exe. Whichever equality breaks names the stage.
    //
    // Readout 0x7C7 = {base[18:0], alu[18:0], mem[18:0], bad[2:0], hits[3:0]} = 64 EXACTLY.
    // 19 bits is ample: the competing bases differ at 0x3850 vs 0x3AE0.
    // =================================================================================
    // REVISED 2026-08-08 08:15, BEFORE building: the first version compared only
    //   alu == base-136   and   mem == alu.
    // Both of those HOLD when the base arrives ALREADY WRONG at EXE — so the instrument would
    // have reported "clean" on precisely the case being hunted. Blind spot found by self-testing
    // the decoder against a synthetic already-wrong-base payload.
    // FIX: also capture the CONTROL store's base (PC 0x8017bcb4, 8 bytes earlier, SAME
    // architectural s0). Then the comparison is SELF-REFERENTIAL — no hardcoded run-specific
    // constant — and reproduces c35's port-level finding at EXE instead:
    //   failing-base != control-base  =>  the base is already wrong when it reaches EXE.
    // The two invariants are kept as single-bit flags to pay for the extra 19-bit field.
    logic [18:0] ag_base_arr [ROB_DEPTH];
    logic [18:0] ag_mem_arr  [ROB_DEPTH];
    logic        ag_agu_arr  [ROB_DEPTH];   // alu == base-136 for this instance
    logic        ag_bwr_arr  [ROB_DEPTH];
    logic        ag_mwr_arr  [ROB_DEPTH];
    logic        ag_port_arr [ROB_DEPTH];   // mem == alu for this instance
    logic [18:0] ag_ctrl_q;                 // control store's base, latest seen (rolling)
    logic [18:0] ag_cb_arr   [ROB_DEPTH];   // ...SNAPSHOTTED per failing-store instance
    logic        ag_cbv_arr  [ROB_DEPTH];   // ...and whether that snapshot is valid
    logic [18:0] ag_base_q, ag_cbase_q, ag_mem_q;
    logic        ag_agu_q, ag_port_q;
    logic [1:0]  ag_bad_q;
    logic [2:0]  ag_hits_q;

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int g = 0; g < ROB_DEPTH; g++) begin
          ag_base_arr[g] <= '0; ag_mem_arr[g] <= '0; ag_agu_arr[g] <= 1'b0;
          ag_bwr_arr[g]  <= 1'b0; ag_mwr_arr[g] <= 1'b0; ag_port_arr[g] <= 1'b0;
          ag_cb_arr[g]   <= '0; ag_cbv_arr[g] <= 1'b0;
        end
        ag_ctrl_q <= '0; ag_base_q <= '0; ag_cbase_q <= '0; ag_mem_q <= '0;
        ag_agu_q  <= 1'b0; ag_port_q <= 1'b0; ag_bad_q <= '0; ag_hits_q <= '0;
      end else begin
        // CONTROL store at EXE (stw_addr_w = 0xffffffff8017bcb4): same s0, 8 bytes earlier.
        if ((current_pc_exe == stw_addr_w) && stw_addr_w != 64'd0)
          ag_ctrl_q <= reg_rdata1_exe[18:0];
        // EXE side: the operand, and whether the ALU add matches it
        if ((current_pc_exe == bp_val_w) && bp_val_w != 64'd0) begin
          ag_base_arr[rob_id_exe] <= reg_rdata1_exe[18:0];
          ag_agu_arr [rob_id_exe] <= (alu_result_exe[18:0] == (reg_rdata1_exe[18:0] - 19'd136));
          ag_bwr_arr [rob_id_exe] <= 1'b1;      // written-flag: 0 must NOT be read as a value
          // BIND the control base to THIS instance. ag_ctrl_q alone is a rolling global
          // latch, so a control store from a LATER call could overwrite it between this
          // instruction's EXE and its commit -- exactly the instance-aliasing that forced
          // the cycles 26/27 retraction (promote-at-commit keyed a PC, not an instruction).
          ag_cb_arr  [rob_id_exe] <= ag_ctrl_q;
          ag_cbv_arr [rob_id_exe] <= (ag_ctrl_q != 19'd0);
        end
        // MEM side: the address actually presented to memory
        // ⚠ FIXED 2026-08-08 09:55 after cycle 40 returned mem=0x00000. The previous version
        // fired on PC MATCH ALONE and OVERWROTE every matching cycle, so it recorded whatever
        // mem_addr_mem happened to be on the LAST such cycle -- including cycles where the store
        // is not driving an address at all (it is a live combinational LSU output). The
        // ag_mwr_arr flag proved the array was WRITTEN, not that the value was MEANINGFUL: a
        // real distinction, and the same family as cycle 37's unwritten-entry void.
        // FIX: (a) gate on mem_write_mem, the store-valid qualifier, and (b) latch the FIRST
        // valid presentation per instance instead of overwriting, so a later idle cycle cannot
        // clobber a good sample.
        if ((current_pc_mem == bp_val_w) && bp_val_w != 64'd0
            && mem_write_mem && !ag_mwr_arr[rob_id_mem]) begin
          ag_mem_arr [rob_id_mem] <= mem_addr_mem[18:0];
          ag_port_arr[rob_id_mem] <= (mem_addr_mem[18:0] ==
                                      (ag_base_arr[rob_id_mem] - 19'd136));
          ag_mwr_arr [rob_id_mem] <= 1'b1;
        end
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          if (ag_hits_q != 3'h7) ag_hits_q <= ag_hits_q + 3'd1;
          // Only judge when BOTH sides were actually written for this instance -- cycle 37 was
          // voided by treating an unwritten array entry (reading 0) as a measured value.
          // THREE failure modes now, not two. The third (base already wrong at EXE) is the
          // one the original version was blind to.
          if (ag_bwr_arr[rob_head] && ag_mwr_arr[rob_head]
              && (!ag_agu_arr[rob_head] || !ag_port_arr[rob_head]
                  || (ag_cbv_arr[rob_head] && ag_base_arr[rob_head] != ag_cb_arr[rob_head]))) begin
            if (ag_bad_q == 2'd0) begin
              ag_base_q  <= ag_base_arr[rob_head];
              ag_cbase_q <= ag_cb_arr[rob_head];
              ag_mem_q   <= ag_mem_arr [rob_head];
              ag_agu_q   <= ag_agu_arr [rob_head];
              ag_port_q  <= ag_port_arr[rob_head];
            end
            if (ag_bad_q != 2'h3) ag_bad_q <= ag_bad_q + 2'd1;
          end
          ag_bwr_arr[rob_head] <= 1'b0; ag_mwr_arr[rob_head] <= 1'b0;   // retire the instance
          ag_cbv_arr[rob_head] <= 1'b0;
        end
      end
    end
`endif

`ifdef IDSTAB
    // =================================================================================
    // IDSTAB (2026-08-08, cycle 39) — is the ID operand STABLE across a multi-cycle stall?
    // Requires MEMSLOT + LDDATA (for the mslot_exe compare and the datbad witness).
    //
    // WHY THIS EXISTS, written BEFORE cycle 38's data landed.
    // Cycle 37 said "the id_exe latch is the defect". Cycle 38 can only weaken that, because
    // a HOLD is structurally incapable of losing a store: pipeline_controller.sv:56-57 makes
    // id_exe_reg_en's stall set a STRICT SUBSET of if_id_reg_en's (the latter adds only
    // div_hazard and trap_ret_delay), so
    //         id_exe_reg_en == 0  IMPLIES  if_id_reg_en == 0,
    // i.e. ID stalls too and the store merely RETRIES. And clr=1 would drive EXE to 0
    // (lib.sv:229, CLR_VALUE=0), not to the measured 0x003AE0. So both remaining outcomes
    //   (a) en=1, wrong data already on data_i at the edge, and
    //   (b) cycle 38's bad==0 while datbad>0 (ID-last == EXE ⇒ transfer INNOCENT)
    // ask the SAME question, which is the one below.
    //
    // THE QUESTION: RS1SRC (c36) and IDXFER (c38) both OVERWRITE their rob_id-indexed array on
    // every matching ID cycle, so both hold the LAST ID sample. Neither can see whether the
    // operand MOVED while the instruction sat at ID. It can move: forward_rd1_id is recomputed
    // every cycle as the producer marches EXE->MEM->WB->regfile, and what the latch captures is
    // whichever source the mux names on the RELEASE cycle. If sel switches to a stale source
    // late (rob.sv:723's ROB read has NO generation compare), the value changes under a
    // perfectly healthy enable — which is exactly a defect that (i) needs no timing violation,
    // (ii) is invisible to 2-state sim, and (iii) fires only when the stall is long enough.
    //
    // So capture the FIRST ID cycle and the LAST ID cycle separately, plus how many cycles the
    // instruction sat there.  first != last  =>  the operand moved at ID, and the two sel
    // fields name what it switched FROM and TO.
    //
    // `seen` is cleared whenever a DIFFERENT instruction occupies ID with that rob_id, which is
    // what makes "first" mean first-for-this-instance rather than first-ever.
    //
    // ⭐ THE ROUTE THIS IS REALLY HUNTING (found 2026-08-08 07:30, reading the RTL while cycle 38
    // loaded). data_path.sv:2880 is
    //        assign reg_rdata1 = rst_rs1_valid ? rf_rdata1 : rob_rs1_data;
    // and the "no forwarding" case 3'b000 feeds straight off it. So when rst_rs1_valid == 0 the
    // operand comes from rob_rs1_data with NO ready check and NO generation compare:
    //   * rob.sv's FWD_GEN_FIX gen-compare guards only `rob_rs1_ready`, and
    //   * `rob_read_stall` (data_path.sv:2926) consults rob_rs1_ready ONLY for sel == 3'b100.
    // A recycled ROB slot therefore serves FOREIGN data through the sel=0 route, unguarded and
    // unstalled. That is precisely why FWD_GEN_FIX was 70/70-green yet silicon-negative: it never
    // touched this route. data_path.sv:977-978 already suspected exactly this and never closed it.
    //
    // Cycle 36 measured sel=0 with rst_rs1_valid=1 (=> register file, correct) — but on ONE
    // sampled cycle. If rst_rs1_valid flips 1 -> 0 later in the same stall, the operand silently
    // switches from the RF to the unguarded ROB read WITHOUT sel changing. So rst_rs1_valid must
    // be captured on the FIRST ID cycle as well as the last; a 1->0 flip IS the signature.
    // `cnt` shrinks 5->4 bits (saturating at 15) to pay for it and keep the concat at 64.
    //
    // Readout 0x7C7 = {f_sel[2:0], f_val[22:0], l_sel[2:0], l_val[22:0], cnt[3:0],
    //                  rstv_f, rstv_l, bad[2:0], hits[2:0]} = 3+23+3+23+4+1+1+3+3 = 64 EXACTLY.
    // =================================================================================
    logic [25:0] is_first_arr [ROB_DEPTH];
    logic [25:0] is_last_arr  [ROB_DEPTH];
    logic [3:0]  is_cnt_arr   [ROB_DEPTH];
    logic        is_seen_arr  [ROB_DEPTH];
    logic        is_rstvf_arr [ROB_DEPTH];
    logic        is_rstv_arr  [ROB_DEPTH];
    logic [25:0] is_first_q, is_last_q;
    logic [3:0]  is_cnt_q;
    logic        is_rstvf_q, is_rstv_q;
    logic [2:0]  is_bad_q, is_hits_q;

    wire [25:0] is_pay_w  = { forward_rd1_id, reg_rdata1_id[22:0] };
    wire        is_at_id_w = (current_pc_id == bp_val_w) && (bp_val_w != 64'd0);

    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int u = 0; u < ROB_DEPTH; u++) begin
          is_first_arr[u] <= '0; is_last_arr[u] <= '0; is_cnt_arr[u] <= '0;
          is_seen_arr[u]  <= 1'b0; is_rstv_arr[u] <= 1'b0; is_rstvf_arr[u] <= 1'b0;
        end
        is_first_q <= '0; is_last_q <= '0; is_cnt_q <= '0;
        is_rstv_q  <= 1'b0; is_rstvf_q <= 1'b0;
        is_bad_q   <= '0; is_hits_q <= '0;
      end else begin
        if (is_at_id_w) begin
          if (!is_seen_arr[rob_id_id]) begin
            is_first_arr[rob_id_id] <= is_pay_w;
            is_rstvf_arr[rob_id_id] <= rst_rs1_valid;   // FIRST cycle's route selector
            is_seen_arr [rob_id_id] <= 1'b1;
            is_cnt_arr  [rob_id_id] <= 4'd1;
          end else if (is_cnt_arr[rob_id_id] != 4'hf) begin
            is_cnt_arr  [rob_id_id] <= is_cnt_arr[rob_id_id] + 4'd1;
          end
          is_last_arr[rob_id_id] <= is_pay_w;          // overwrite => LAST ID cycle
          is_rstv_arr[rob_id_id] <= rst_rs1_valid;
        end else begin
          // a different instruction now holds this ID slot => next match starts a new instance
          is_seen_arr[rob_id_id] <= 1'b0;
        end

        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          if (is_hits_q != 3'h7) is_hits_q <= is_hits_q + 3'd1;
          // "bad" here = the operand MOVED while the instruction waited at ID
          if (is_first_arr[rob_head] != is_last_arr[rob_head]) begin
            if (is_bad_q == 3'd0) begin
              is_first_q <= is_first_arr[rob_head];
              is_last_q  <= is_last_arr [rob_head];
              is_cnt_q   <= is_cnt_arr  [rob_head];
              is_rstvf_q <= is_rstvf_arr[rob_head];
              is_rstv_q  <= is_rstv_arr [rob_head];
            end
            if (is_bad_q != 3'h7) is_bad_q <= is_bad_q + 3'd1;
          end
        end
      end
    end
`endif

`ifdef MEMSEEN_CHECK
    // =================================================================================
    // MEMSEEN_CHECK (2026-08-07) — SIM-ONLY. NEVER put this define in a silicon wrapper.
    //
    // THE INVARIANT: every instruction that commits must have PRESENTED AT MEM at least once
    // since it was allocated. Cycle 26 measured a base that was correct at ID and EXE and wrong
    // at MEM, and the leading explanation is that exe_mem re-presented a STALE bundle — i.e. the
    // committing instruction's own bundle never reached MEM. That is exactly this invariant.
    //
    // WHY THIS IS THE RED GATE the red-before-green policy demands: it is stated over the
    // pipeline's own structure, needs no kernel PCs, and runs inside the existing 70/70. If it
    // fires in the stock regression, the defect is reproducible in Verilator in seconds instead
    // of a ~2 h board cycle. If it never fires, 70/70 is BLIND to this path and any fix judged
    // by 70/70 alone is unjustified — which would itself explain five 70/70-green,
    // silicon-negative fixes.
    //
    // Bit per rob_id: SET when the instruction is valid at MEM, CLEARED at its commit. A rob_id
    // reused without ever passing MEM commits with bit=0 => fire. The
    // `!(inst_valid_mem && rob_id_mem == rob_head)` term suppresses the legitimate same-cycle
    // MEM-and-commit case, which is not a violation.
    //
    // Uses only signals already proven live in this scope (rob_head, rob_head_commit,
    // rob_id_mem, commit_exception_pc are all used by BASECMP/TRIPOINT above); deliberately
    // avoids rob_insert_id, which is declared at ~7141 and would be a use-before-declaration.
    // =================================================================================
    logic [ROB_DEPTH-1:0] memseen_q;
    logic [15:0]          memseen_bad_q;
    logic [63:0]          memseen_pc_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        memseen_q <= '0; memseen_bad_q <= '0; memseen_pc_q <= '0;
      end else begin
        if (inst_valid_mem) memseen_q[rob_id_mem] <= 1'b1;
        if (rob_head_commit) begin
          if (!memseen_q[rob_head] && !(inst_valid_mem && (rob_id_mem == rob_head))) begin
            if (memseen_bad_q != 16'hffff) memseen_bad_q <= memseen_bad_q + 16'd1;
            if (memseen_bad_q == 16'd0)    memseen_pc_q  <= commit_exception_pc;
            $display("MEMSEEN_VIOLATION t=%0t rob_head=%0d pc=%h (n=%0d)",
                     $time, rob_head, commit_exception_pc, memseen_bad_q + 16'd1);
          end
          memseen_q[rob_head] <= 1'b0;
        end
      end
    end
    final $display("MEMSEEN_SUMMARY violations=%0d first_pc=%h", memseen_bad_q, memseen_pc_q);
`endif

`ifdef BADCTX
    // =================================================================================
    // BADCTX (2026-08-07): capture the MACHINE STATE at the mismatching invocation.
    // BASECMP proved the defect is RARE (1 bad in 130) ⇒ NOT a static instruction property
    // (a W-op/offset/back-to-back cause would corrupt all 130). The trigger is a DYNAMIC
    // coincidence. So stop asking WHAT the instruction is and capture WHEN it happens:
    // freeze the concurrent control state on the single mismatch. Read via 0x7C7:
    //   [63:56] rob_head          [55:48] num_entries
    //   [47] trap        [46] pc_sel_mem   [45] trap_mret_mem  [44] trap_sret_mem
    //   [43] sfencevmaM  [42] fenceiM      [41] lsu_stall      [40] mem_write_mem
    //   [39] sel_hptw    [38] rob_head_commit                  [37:32] (rsvd)
    //   [31:16] pairs    [15:0] mismatches
    // =================================================================================
    logic [63:0] badctx_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) badctx_q <= '0;
      else if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0
               && bcmp_a_v && ((eaw2_ld_p + 64'd136) != bcmp_a_p) && (bcmp_bad == 16'd0)) begin
        badctx_q <= { rob_head, 3'd0, rob_n[4:0],
                      trap, pc_sel_mem, trap_mret_mem, trap_sret_mem,
                      sfencevmaM, fenceiM, lsu_stall, mem_write_mem,
                      sel_hptw, rob_head_commit, 6'd0,
                      16'd0, 16'd0 };
      end
    end
`endif

`ifdef BASECMP
    // =================================================================================
    // BASECMP (2026-08-07): PER-INVOCATION BASE COMPARATOR — the RED gate this hunt lacks.
    // Measured: within ONE invocation, `bcb4 sd a5,-208(s0)` yields the CORRECT base while
    // `bcbc sd a5,-136(s0)` yields one 0x220 too high. Both stores are in the same function
    // with the same s0. So the RTL can compare them itself:
    //   base_A = EA_A + 208  (PC_A = 0x7D0 armed, the KNOWN-GOOD store)
    //   base_B = EA_B + 136  (PC_B = 0x7D7 armed, the FAILING store)
    // A mismatch is a DEFECT EVENT. Counting them turns one sampled invocation into an error
    // RATE, and the identical comparator runs in Verilator — where a directed
    // W-op -> dependent-store sequence can be swept under injected stalls until it fires.
    // Readout: 0x7D1 = first mismatching base_A, 0x7D2 = first mismatching base_B,
    //          0x7C7 = {pairs_compared[15:0], mismatches[15:0], 32'd0}
    // Offsets are parameters of the armed pair; keep them in sync with the armed PCs.
    // =================================================================================
    logic [63:0] bcmp_a_p, bcmp_b_p, bcmp_a_q, bcmp_b_q;
    logic        bcmp_a_v, bcmp_b_v;
    logic [15:0] bcmp_pairs, bcmp_bad;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        bcmp_a_p <= '0; bcmp_b_p <= '0; bcmp_a_q <= '0; bcmp_b_q <= '0;
        bcmp_a_v <= 1'b0; bcmp_b_v <= 1'b0; bcmp_pairs <= '0; bcmp_bad <= '0;
      end else begin
        if (rob_head_commit && (commit_exception_pc == stw_addr_w) && stw_addr_w != 64'd0) begin
          bcmp_a_p <= eaw2_st_p + 64'd208; bcmp_a_v <= 1'b1;   // known-good store's base
        end
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          bcmp_b_p <= eaw2_ld_p + 64'd136; bcmp_b_v <= 1'b1;   // failing store's base
          if (bcmp_a_v) begin
            bcmp_pairs <= bcmp_pairs + 16'd1;
            if ((eaw2_ld_p + 64'd136) != bcmp_a_p) begin
              bcmp_bad <= bcmp_bad + 16'd1;
              if (bcmp_bad == 16'd0) begin      // capture the FIRST mismatching pair
                bcmp_a_q <= bcmp_a_p; bcmp_b_q <= eaw2_ld_p + 64'd136;
              end
            end
            bcmp_a_v <= 1'b0;                   // one pairing per A
          end
        end
      end
    end
`endif

`ifdef EAW2
    // =================================================================================
    // EAW2 (2026-08-07): FRAME-INDEPENDENT store-vs-load EA comparison.
    // The store (armed PC, 0x7D0) and the load 148B later share the SAME s0 and nothing
    // writes s0 between them. Capture BOTH effective addresses, each promoted at ITS OWN
    // commit, and compare. This needs NO frame pointer and NO knowledge of the true s0 —
    // the previous "stale base" reading was invalid because `fp` at halt belongs to the
    // TRAP HANDLER, not to rmqueue_bulk.
    //   equal    -> the write did not LAND where the load then read (write-completion path)
    //   differ   -> operand-delivery defect, and the delta names which one is stale
    // The second PC is armed via CSR 0x7D7 (BADPTR BPVAL, RW, idle). Readout:
    //   0x7D1 = store EA (promoted at the store's commit)
    //   0x7D2 = load  EA (promoted at the load's commit)
    //   0x7C7 = {store_hits[15:0], load_hits[15:0], 32'd0}  positive control for BOTH
    // =================================================================================
    logic [63:0] eaw2_st_p, eaw2_ld_p, eaw2_st_q, eaw2_ld_q;
    logic [15:0] eaw2_st_n, eaw2_ld_n;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        eaw2_st_p <= '0; eaw2_ld_p <= '0; eaw2_st_q <= '0; eaw2_ld_q <= '0;
        eaw2_st_n <= '0; eaw2_ld_n <= '0;
      end else begin
        if (current_pc_mem == stw_addr_w  && stw_addr_w  != 64'd0) eaw2_st_p <= alu_result_mem;
        if (current_pc_mem == bp_val_w    && bp_val_w    != 64'd0) eaw2_ld_p <= alu_result_mem;
        if (rob_head_commit && (commit_exception_pc == stw_addr_w) && stw_addr_w != 64'd0) begin
          eaw2_st_q <= eaw2_st_p; eaw2_st_n <= eaw2_st_n + 16'd1;
        end
        if (rob_head_commit && (commit_exception_pc == bp_val_w) && bp_val_w != 64'd0) begin
          eaw2_ld_q <= eaw2_ld_p; eaw2_ld_n <= eaw2_ld_n + 16'd1;
        end
      end
    end
`endif

`ifdef EAWITNESS
    // =================================================================================
    // EAWITNESS (2026-08-07): WHICH INPUT of the EA is stale?
    // Proven: every MEM presentation of the armed store carries the SAME stale EA while
    // ID+EXE operands are correct ⇒ the staleness is created in the EXE→MEM capture.
    // Capture the three EA ingredients at the armed PC's MEM cycle, promote at commit:
    //   0x7DA = reg_rdata1_mem  (the base operand AS SEEN AT MEM)
    //   0x7DB = alu_result_mem  (the EA itself, post crypto-mux)
    //   0x7DC = imm_mem
    // rdata1_mem stale  -> the id_exe/exe_mem OPERAND capture (re-add the 2212-2236 snapshot mux)
    // rdata1_mem right  -> the ALU/crypto-mux result path (alu_result_mem/crypto_alu_result)
    // =================================================================================
    logic [63:0] eaw_r1_p, eaw_alu_p, eaw_imm_p;
    logic [63:0] eaw_r1_q, eaw_alu_q, eaw_imm_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        eaw_r1_p <= '0; eaw_alu_p <= '0; eaw_imm_p <= '0;
        eaw_r1_q <= '0; eaw_alu_q <= '0; eaw_imm_q <= '0;
      end else begin
        if (current_pc_mem == stw_addr_w && stw_addr_w != 64'd0) begin
          eaw_r1_p  <= reg_rdata1_mem;
          eaw_alu_p <= alu_result_mem;
          eaw_imm_p <= imm_mem;
        end
        if (rob_head_commit && (commit_exception_pc == stw_addr_w)) begin
          eaw_r1_q  <= eaw_r1_p;
          eaw_alu_q <= eaw_alu_p;
          eaw_imm_q <= eaw_imm_p;
        end
      end
    end
`endif

`ifdef STQTRACE
    // pipeline-side identity for the store-queue tracker: the armed PC occupies MEM with a store
    logic [63:0] stq_info_w, stq_enq_addr_w, stq_iss_addr_w;
    wire stq_pcm_w = (current_pc_mem == stw_addr_w) && (stw_addr_w != 64'd0);
`endif

`ifdef STREPLAY_CHECK
    // =================================================================================
    // RED GATE (2026-08-06, sim-only): STORE-REPLAY ADDRESS STABILITY.
    // Silicon measured (0x7C7 vs 0x7D1, 4 reproductions): the SAME static store presented
    // DIFFERENT addresses across MEM occurrences (~3 replays per commit), each consistent
    // with s0-136 for a DIFFERENT (older) frame base -- i.e. the base-register forward
    // read served a RECYCLED ROB slot's data (rob.sv:723 has no gen compare).
    // INVARIANT: all MEM presentations of one store (same rob_id, no flush in between,
    // not yet committed) must present the SAME address. Any difference = RED.
    // Observation-only; drives nothing. Zero-fire => stimulus insufficient, DISCARD.
    // =================================================================================
    logic [63:0] srp_addr_q  [ROB_DEPTH-1:0];
    logic        srp_valid_q [ROB_DEPTH-1:0];
    logic [31:0] srp_fire_q, srp_pres_q;
    initial $display("[STREPLAY_BUILD] v4: flush-qualified + !sel_hptw + pc!=0");
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        for (int i = 0; i < ROB_DEPTH; i++) begin
          srp_addr_q[i] <= '0; srp_valid_q[i] <= 1'b0;
        end
        srp_fire_q <= '0; srp_pres_q <= '0;
`ifdef SATP_WRITE_REFETCH
      end else if (trap | pc_sel_mem | trap_mret_mem | trap_sret_mem | sfencevmaM | fenceiM | satp_wr_mem) begin
`else
      end else if (trap | pc_sel_mem | trap_mret_mem | trap_sret_mem | sfencevmaM | fenceiM) begin
`endif
        // ANY flush source (trap, branch redirect, xret, fences) recycles wrong-path rob_ids --
        // reset tracking wholesale, else a new occupant of a recycled id fires FALSELY.
        for (int i = 0; i < ROB_DEPTH; i++) srp_valid_q[i] <= 1'b0;
      end else begin
        // entry retires: stop tracking its rob_id (slot may be recycled next)
        if (rob_head_commit) srp_valid_q[rob_head] <= 1'b0;
        if (mem_write_mem && !sel_hptw && (current_pc_mem != 64'd0)) begin
          // !sel_hptw: HPTW page-walk writes present WALKER addresses under the stalled
          // instruction's rob_id_mem -- a false-fire source, not store-replay instability.
          srp_pres_q <= srp_pres_q + 32'd1;
          if (!srp_valid_q[rob_id_mem]) begin
            srp_valid_q[rob_id_mem] <= 1'b1;
            srp_addr_q[rob_id_mem]  <= mem_addr_mem;
          end else if (srp_addr_q[rob_id_mem] != mem_addr_mem) begin
            srp_fire_q <= srp_fire_q + 32'd1;
            $display("[STREPLAY] t=%0t RED: store rob_id=%0d re-presented addr %h (was %h) pc=%h",
                     $time, rob_id_mem, mem_addr_mem, srp_addr_q[rob_id_mem], current_pc_mem);
          end
        end
      end
    end
    final begin
      $display("[STREPLAY_SUMMARY] presentations=%0d addr_changes=%0d", srp_pres_q, srp_fire_q);
      if (srp_pres_q == 0)
        $display("[STREPLAY_SUMMARY] *** ZERO STORES -- stimulus never exercised; DISCARD ***");
      else if (srp_fire_q == 0)
        $display("[STREPLAY_SUMMARY] no replay address instability under this stimulus");
    end
`endif

`ifdef STWATCH_CADDR
    // =================================================================================
    // STWATCH_CADDR (2026-08-06): the address of the LAST **COMMITTED** execution of the
    // armed PC. The PCMODE latch above records the last MEM-stage occurrence, which can be
    // SPECULATIVE or a replay -- measured 390 MEM occurrences vs 130 commits (exactly 3x)
    // for the store under test, so the last-MEM address alone cannot be attributed. This
    // register promotes the staged MEM address ONLY when the committing ROB head's PC
    // equals the armed PC (commit_exception_pc / rob_head_commit, both module-scope).
    // Readout decides three ways:
    //   caddr == the intended fp-136 PA  -> committed store presented the RIGHT address
    //                                       => the write is lost AFTER MEM (cache/comm_q)
    //   caddr == the stale-frame PA      -> committed store used a STALE s0
    //                                       => writeback/forwarding defect (arithmetic proof)
    //   caddr == 0 (never promoted)      -> the store never presented-and-committed
    // CSR 0x7C7 (RO). Zero is a safe "never" sentinel: no store targets PA 0.
    // =================================================================================
    logic [63:0] stw_caddr_q;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin
        stw_caddr_q <= '0;
      end else if (stw_pcmode && rob_head_commit && (commit_exception_pc == stw_addr_w)) begin
        stw_caddr_q <= stw_pc_q;   // stw_pc_q holds the latest MEM address staged for this PC
      end
    end
`endif
`endif
        logic rob_head_is_store;  // store at MEM matching ROB head, bypass comp_q
        logic [$clog2(ROB_DEPTH):0] rob_n;  // current ROB occupancy
        logic commit_store;
        logic [$clog2(ROB_DEPTH)-1:0] commit_rob_id;
        logic [63:0] commit_data;

        // AMO LSU-ROB signals
        logic        lsu_amo_set_store;
        logic [$clog2(ROB_DEPTH)-1:0] lsu_amo_rob_id;
    
        logic commit_pc_select;
        logic commit_trap_mret;
        logic commit_trap_sret;
        logic [63:0] commit_next_pc;
        logic commit_exception;
        logic [5:0] commit_exception_code;
        logic [63:0] commit_exception_pc;
        logic [63:0] commit_mtval;
`ifdef INT_BOUNDARY_GATE
        // AUDIT-FIX INT1/INT2: ROB instruction-commit boundary (head valid & retiring).
        logic        rob_head_commit;
        // AUDIT-FIX INT4: csr_file's real "this trap is an interrupt" flag.
        logic        is_interrupt_w;
`endif
`ifdef FWD_GEN_FIX
        logic [2:0] fwdgen_rs1_w, fwdgen_rs2_w, fwdgen_exe_w;
`endif
        logic [63:0] rob_rs1_data;
        logic [63:0] rob_rs2_data;
        logic        rob_rs1_ready;
        logic        rob_rs2_ready;
    
    
        // RST signals
        // rs1_rob_id and rs2_rob_id are now output ports
    
        logic [$clog2(ROB_DEPTH)-1:0] mul_rob_id;
    
    
        logic        mem_write_mem; 
        logic [2:0]  mem_op_mem;
        logic [63:0] mem_addr_mem;
        logic [63:0] mem_wdata_mem;
    
    
    
    
        // turned data and pc to 64 bits!
        `ifdef tracer 
            logic [31:0] inst_wb;
            logic [4:0]  rs1_mem;
            logic [4:0]  rs1_wb, rs2_wb;
            logic [63:0] reg_rdata1_wb, reg_rdata2_wb;
            logic [63:0] current_pc_wb;
            logic [63:0] mem_wdata_wb, mem_addr_wb;
        `endif
    
        // ============================================   
        //                Fetch Stage 1 
        // ============================================  
     
        // pc adder (accomodated for 64 bits [tvec, trap_pc_tmp..])
        logic increment_pc_by_2;
        logic hold_pc;
        // hw048: ILA visibility — exception_mem fires on memory-stage trap
        logic exception_mem;
        // inst_valid_mem-gated branch/jump redirect (see no_jump below)
        logic pc_sel_mem_v;

        assign pc_plus_4_if1 = hold_pc           ? (corrected_pc_if1) : (corrected_pc_if1 + 4);
        assign pc_minus_2_if1 = current_pc_if1 - 2;
        assign trap_base_pc = { tvec[63:2], 2'b00 };
         // Asynchronous interrupts set pc to BASE+4×cause (ref: c3.1 pg40)
`ifdef INT_BOUNDARY_GATE
        // AUDIT-FIX INT4 (cvw trap.sv / cva6 csr_regfile): the vectored 4*cause offset
        // applies ONLY to interrupts. The old `~commit_exception` proxy is the ROB-head
        // exception bit, unrelated to whether THIS cycle's trap is an interrupt — on an
        // interrupt+exception collision it wrongly routed the interrupt to BASE. Use the
        // real is_interrupt_w (= csr_file take_interrupt) instead.
        assign trap_pc_tmp  = (tvec[1:0] == 2'b01 && is_interrupt_w) ? (trap_base_pc + (trap_cause << 2)) : {1'b0,trap_base_pc};
`else
        assign trap_pc_tmp  = (tvec[1:0] == 2'b01 && ~commit_exception) ? (trap_base_pc + (trap_cause << 2)) : {1'b0,trap_base_pc};
`endif
        assign trap_pc      = trap_pc_tmp[63:0];
    
        // assign no_jump = ~(trap | (trap_ret & dont_trap) | commit_pc_select);
        // pc_sel_mem (branch/jump taken, from branch_controller) is NOT gated by
        // inst_valid_mem at its source — unlike sfencevmaM/fenceiM (lines ~1641-1642)
        // and illegal_inst_mem (~1637). A stale branch/jump can sit in the EXE/MEM
        // pipeline register with branch_mem/jump_mem still asserted while
        // inst_valid_mem is low (e.g. during the multi-cycle uncached-store stall),
        // re-firing pc_sel_mem every cycle and force-redirecting the PC (pc_reg_en is
        // bypassed via ~no_jump in the PC wen). Gate it by inst_valid_mem to mirror
        // the fence redirects. Silicon-only: functional sim doesn't hold a stale
        // branch in MEM long enough to expose the re-fire.
        // PC_PROBE MEASUREMENT (2026-06-13): revert the redirect-gate fix to the
        // contradiction-era (committed/pre-fix) behavior so the ILA observes the
        // SAME logic that produced the StageAB-vs-proof contradiction. pc_sel_mem_v
        // here is just a renamed alias of the UNGATED pc_sel_mem so the rest of the
        // file + the ILA probe still reference pc_sel_mem_v.
        assign pc_sel_mem_v = pc_sel_mem;
`ifdef SATP_WRITE_REFETCH
        assign no_jump = ~(trap | trap_ret_mem | pc_sel_mem_v | sfencevmaM | fenceiM | satp_wr_mem);
`else
        assign no_jump = ~(trap | trap_ret_mem | pc_sel_mem_v | sfencevmaM | fenceiM); // redirect PC at MEM stage for trap returns, branches, traps, SFENCE.VMA, and FENCE.I
`endif

        assign trap_ret_mem = trap_mret_mem | trap_sret_mem;

`ifdef REFIRE_ASSERT
        // TB-only RED gate (2026-07-30): the flush_rst re-fire hypothesis. pc_sel_mem/
        // trap_mret_mem/trap_sret_mem are UNGATED by inst_valid_mem (unlike sfencevmaM/
        // fenceiM), so a wrong-path branch/mret frozen in exe_mem drives flush_rst
        // (rob.sv:186) while the MEM instr is INVALID -> spurious RST revalidate ->
        // stale reg_file read. This counts how often the redirect fires on an invalid
        // MEM instr (the NECESSARY condition). If 0 over a boot, the mechanism is inert.
        // CORRECTED (2026-07-30): the re-fire is flush_rst-drivers HELD HIGH for MANY
        // consecutive cycles during a stall (frozen exe_mem holds pc_sel_mem/traps high),
        // NOT a "redirect with inst_valid low" (inst_valid_mem is ALSO held high while
        // frozen). A legit redirect is a 1-cycle pulse; a re-fire is a long run. We count
        // the longest consecutive run of the ungated flush_rst drivers, and how many runs
        // exceed 2 cycles (the re-fire), plus whether inst_valid_mem is held high through them.
        integer rf_run, rf_maxrun, rf_longruns, rf_ivhigh_runs;
        initial begin rf_run = 0; rf_maxrun = 0; rf_longruns = 0; rf_ivhigh_runs = 0; end
        always @(posedge clk) begin
            if (pc_sel_mem | trap_mret_mem | trap_sret_mem) begin
                rf_run <= rf_run + 1;
                if (rf_run + 1 > rf_maxrun) rf_maxrun <= rf_run + 1;
            end else begin
                if (rf_run > 2) begin
                    rf_longruns <= rf_longruns + 1;
                    if (inst_valid_mem_run_high) rf_ivhigh_runs <= rf_ivhigh_runs + 1;
                    if (rf_longruns < 20)
                        $display("[REFIRE] t=%0t flush_rst-driver held HIGH for %0d cycles (re-fire), rob_id_mem=%0d",
                                 $time, rf_run, rob_id_mem);
                end
                rf_run <= 0;
            end
        end
        // track if inst_valid_mem stayed high through the current run (informational)
        logic inst_valid_mem_run_high;
        always @(posedge clk) begin
            if (!(pc_sel_mem | trap_mret_mem | trap_sret_mem)) inst_valid_mem_run_high <= 1'b1;
            else if (~inst_valid_mem) inst_valid_mem_run_high <= 1'b0;
        end
        // EXACT re-fire condition: exe_mem FROZEN (reg_en=0) while a branch/mret redirect
        // is pending in MEM. This is what makes flush_rst re-fire (the held branch). If 0
        // over a run, the branch is NEVER frozen in MEM in functional sim (=> silicon-only,
        // the clear path clears it in sim but silicon timing holds it).
        integer freeze_redir_cnt, freeze_redir_maxrun, freeze_redir_run;
        integer freeze_sf_cnt, freeze_sf_maxrun, freeze_sf_run;   // sfence-frozen (positive control)
        initial begin freeze_redir_cnt=0; freeze_redir_maxrun=0; freeze_redir_run=0; freeze_sf_cnt=0; freeze_sf_maxrun=0; freeze_sf_run=0; end
        // CORRECTED 2026-07-31: the exe_mem clear is `(exe_mem_reg_clr & mem_wb_reg_en) | ...`
        // (data_path.sv:2516) -> a redirect is BLOCKED from clearing when mem_wb_reg_en=0, NOT
        // exe_mem_reg_en. The earlier gate (~exe_mem_reg_en) measured the WRONG signal and
        // wrongly reported FROZEN-branch=0 (the audit flagged this refutation as CONFIRMED-FALSE).
        always @(posedge clk) begin
            if (~mem_wb_reg_en & (pc_sel_mem | trap_mret_mem | trap_sret_mem)) begin
                freeze_redir_cnt <= freeze_redir_cnt + 1;
                freeze_redir_run <= freeze_redir_run + 1;
                if (freeze_redir_run + 1 > freeze_redir_maxrun) freeze_redir_maxrun <= freeze_redir_run + 1;
            end else freeze_redir_run <= 0;
            // parallel: sfence held in MEM during a stall (the KNOWN livelock class)
            if (~mem_wb_reg_en & sfencevmaM) begin
                freeze_sf_cnt <= freeze_sf_cnt + 1;
                freeze_sf_run <= freeze_sf_run + 1;
                if (freeze_sf_run + 1 > freeze_sf_maxrun) freeze_sf_maxrun <= freeze_sf_run + 1;
            end else freeze_sf_run <= 0;
        end
        final $display("[REFIRE] driver-run=%0d refires=%0d iv-held=%0d ; FROZEN-branch/mret=%0d(max %0d) ; FROZEN-sfence=%0d(max %0d)",
                       rf_maxrun, rf_longruns, rf_ivhigh_runs, freeze_redir_cnt, freeze_redir_maxrun, freeze_sf_cnt, freeze_sf_maxrun);
`endif

        always_comb begin
            if      (dbg_ret)          next_pc_if1 = dpc;
            else if (trap)             next_pc_if1 = trap_pc;
            else if (trap_ret_mem)     next_pc_if1 = trap_return_pc; // redirect at MEM stage, not commit
`ifdef SATP_WRITE_REFETCH
            else if (sfencevmaM | satp_wr_mem) next_pc_if1 = pc_plus_4_mem;  // SFENCE.VMA / satp write: re-fetch under the new translation
`else
            else if (sfencevmaM)       next_pc_if1 = pc_plus_4_mem;  // SFENCE.VMA: re-fetch after fence
`endif
            else if (fenceiM)          next_pc_if1 = pc_plus_4_mem;  // FENCE.I: re-fetch to see stores to insn mem
            else if (pc_sel_mem_v)     next_pc_if1 = pc_jump_mem;
            else                       next_pc_if1 = pc_plus_4_if1;
        end
    
        // ============================================
        //               Program Counter
        // ============================================
    
        // changed to 64 bits!
    
        n_bit_reg #( // TODO might need a register with clear
            .n(64),
            `ifdef BOOT
    		.RESET_VALUE(64'hfffff000)
    	`elsif VCS_SIM
    		`ifdef tracer
                         .RESET_VALUE(64'h80000000)
                            // .RESET_VALUE(64'h10000000)
    		`else 
    	             .RESET_VALUE(64'h80000000)
    		`endif
                //.RESET_VALUE(64'hFFFFF000)
        `elsif VIVADO_SIM
                .RESET_VALUE(64'h80000000)
    	`elsif tracer
                .RESET_VALUE(64'h80000000)
        `else
                .RESET_VALUE(64'hfffff000)
        `endif
    
        ) PC_inst (
            .clk(clk),
            .reset_n(reset_n),
            // bug#4 fix: include dbg_ret so a debug RESUME force-loads next_pc_if1
            // (=dpc) into the PC even when the IF stage is stalled. Without this,
            // resuming a HALTREQ_FORCE-halted (wedged mid-fetch) core kept the
            // stale PC and the core ran garbage instead of the debugger-set dpc.
            .wen(pc_reg_en | ~no_jump | dbg_ret),
            .data_i(next_pc_if1),
            .data_o(current_pc_if1)
        );
`ifdef IADU_NOC_FORCE0
        // IADU_NOC_FORCE0 (2026-09-07, CANDIDATE fix11, inert unless defined): break the standing
        // combinational loop iadu.o_increment_pc_by_2 -> corrected_pc_if1 -> hptw_pcspill -> IMMU VAdr
        // -> I$ way/data mux -> iadu (Verilator UNOPTFLAT; Vivado Synth 8-295 + 51x set_false_path
        // -through hptw_pcspill => UNTIMED). The no-C image never has a compressed parcel, so the
        // correction is functionally constant 0 for it: tie it off. NOT for a C-enabled image.
        assign corrected_pc_if1 = current_pc_if1;
`else
        assign corrected_pc_if1 = increment_pc_by_2 ? (pc_minus_2_if1):(current_pc_if1);
`endif
        // assign current_pc_if    = corrected_pc_if1;


        //==============================================
        //              IMMU
        //==============================================

        //csr_file signals
        bit [63 : 0] SATP_REGW;
        bit STATUS_MXR;
        bit STATUS_SUM;
`ifdef SYS_TW_TVM_TRAP
        bit STATUS_TW;   // AUDIT-FIX CORE-B5: mstatus.TW
`ifdef XRET_PRIV_ILLEGAL
        bit STATUS_TSR;  // mstatus.TSR
`endif
        bit STATUS_TVM;  // AUDIT-FIX CORE-B5: mstatus.TVM
`endif
        bit STATUS_MPRV;
        bit [1 : 0] STATUS_MPP; 
`ifdef SRET_PRIV_FETCH
        bit STATUS_SPP;
`endif
        bit ENVCFG_PBMTE;   
        bit ENVCFG_ADUE;
        bit TLBFlush;
        bit Exec_to_mem_prev;
        bit ITLBMissOrUpdateAF;
        bit ITLBMissF;
        bit InstrUpdateAF;
        var logic [7 : 0] PMPCFG_ARRAY_REGW [P.PMP_ENTRIES-1 : 0];
        var logic [53 : 0] PMPADDR_ARRAY_REGW [P.PMP_ENTRIES-1 : 0];
        logic [1:0] current_priv_mode;

        bit hptw_instr_page_fault;
        bit hptw_instr_access_fault;
        bit instr_page_fault_if;
        bit instr_access_fault_if;
        bit final_instr_pf_if;
        bit final_instr_af_if;

        //Flop to capture the enable signal of execute to memory from previous stage
        always_ff@(posedge clk or negedge reset_n)
            begin
                if(!reset_n)
                    Exec_to_mem_prev <= 1'b0;
                else
                    Exec_to_mem_prev <= exe_mem_reg_en; //Storing previous stage
            end

        // sfencevmaM is driven from the MEM-stage pipeline register (see below)
        //
        // SILICON HPTW LIVELOCK FIX (2026-06-14, v2): TLBFlush MUST be a true
        // single-cycle pulse. The previous `sfencevmaM & ~Exec_to_mem_prev` form
        // did NOT pulse when the pipeline STALLS: while a `sd -> sfence.vma -> ld`
        // sequence is in flight, the sd (or ld) takes a DTLB miss and the HPTW
        // walks for ~14 cycles. During that stall the sfence sits in MEM with
        // sfencevmaM held high and exe_mem_reg_en=0, so Exec_to_mem_prev stays 0
        // and TLBFlush stayed HIGH continuously. When the HPTW reached LEAF and
        // asserted DTLBWriteM, the held-high TLBFlush forced the new megapage
        // entry's valid bit to ~TLBFlush=0 (tlbcamline.sv:105) -> the DTLB write
        // never satisfied the re-lookup -> DTLBMissM re-asserted -> the walker
        // re-walked forever (the 9-cycle silicon livelock in Linux __set_fixmap).
        // Behavioral-DDR sim only exposes it when the sd/sfence/ld actually run
        // (start the replica at the sd, not the ld), because then the sfence is
        // resident in MEM concurrently with the load's HPTW walk.
        //
        // Fix: edge-detect sfencevmaM and emit a self-clearing one-shot. This
        // (a) flushes the TLB exactly once per sfence as intended, and (b) is
        // guaranteed NOT to be high on a later cycle when the HPTW writes the
        // DTLB during the same stall. A pending sfence still flushes correctly:
        // the one-shot fires the cycle it first appears in MEM; the sfence then
        // re-fetches (line ~482) so any TLB state filled meanwhile is re-flushed
        // by program order if architecturally required.
`ifdef SATP_WRITE_REFETCH
        logic sfencevmaM_pure;            // pure SFENCE.VMA (TLB flush only); assigned next to sfencevmaM
`endif
        logic sfencevma_seen_q;
        always_ff @(posedge clk or negedge reset_n)
            if (!reset_n)            sfencevma_seen_q <= 1'b0;
`ifdef SATP_WRITE_REFETCH
            else if (~sfencevmaM_pure) sfencevma_seen_q <= 1'b0; // re-arm when sfence leaves MEM
`else
            else if (~sfencevmaM)    sfencevma_seen_q <= 1'b0; // re-arm when sfence leaves MEM
`endif
            else if (TLBFlush)       sfencevma_seen_q <= 1'b1; // latch: pulse consumed
`ifdef SFENCE_BUGGY
        // POSITIVE CONTROL (2026-07-31, TB-only): re-enable the ORIGINAL BUGGY sfence form
        // to validate the RED-gate methodology on the KNOWN held-high re-fire (the sfence
        // livelock). hptw_megapage_tlbflush_test should LIVELOCK/fail with this; the fixed
        // one-shot below flips it GREEN. Confirms the sim CAN expose this bug class.
`ifdef SATP_WRITE_REFETCH
        assign TLBFlush = sfencevmaM_pure & ~Exec_to_mem_prev;
`else
        assign TLBFlush = sfencevmaM & ~Exec_to_mem_prev;
`endif
`else
`ifdef SATP_WRITE_REFETCH
        assign TLBFlush = sfencevmaM_pure & ~sfencevma_seen_q & ~DTLBWriteM & ~ITLBWriteF; // FIXED one-shot (restored 2026-06-14 after a subagent's before/after test left the buggy form active)
`else
        assign TLBFlush = sfencevmaM & ~sfencevma_seen_q & ~DTLBWriteM & ~ITLBWriteF; // FIXED one-shot (restored 2026-06-14 after a subagent's before/after test left the buggy form active)
`endif
        // ORIGINAL BUGGY form (DO NOT use): assign TLBFlush = sfencevmaM & ~Exec_to_mem_prev;
`endif

`ifdef HPTW_TLB_PROBE
        always @(posedge clk) if (DTLBWriteM || (sfencevmaM && sel_hptw))
            $display("[FLUSHPROBE] @t=%0t sfencevmaM=%b Exec_to_mem_prev=%b TLBFlush=%b DTLBWriteM=%b sel_hptw=%b inst_valid_mem=%b mem_wb_reg_clr=%b",
                     $time, sfencevmaM, Exec_to_mem_prev, TLBFlush, DTLBWriteM, sel_hptw, inst_valid_mem, mem_wb_reg_clr);
`endif


        // ============================================================
        // MRET_PRIV_FETCH_FIX (2026-06-20): trap-return privilege-vs-fetch race.
        //
        // The PC redirect to mepc on `mret` fires at the MEM stage
        // (trap_mret_mem, data_path.sv:728) but `current_priv_mode` is only
        // updated by the COMMIT-stage mret (commit_trap_mret -> csr_file.sv:349),
        // which is >=1 cycle LATER (in-order commit; the mret may wait at the ROB
        // head). So the FIRST fetch of mepc after an mret is translated by the
        // I-MMU while PrivilegeModeW still reads M(3). With priv==M the I-TLB's
        // `Translate` gate (tlbcontrol.sv:67) is forced 0, so the raw high kernel
        // VA is sent untranslated to the PMA checker -> InstrAccessFault ->
        // re-trap -> livelock. PROVEN in Verilator boot (mretdbg probes, 2026-06-20):
        //   MEM-stage mret @T:   trap_mret_mem=1, CurPriv=M, mepc=0xffffffff80009158, MPP=S
        //   fetch @T+1 (I-MMU):  CurPriv=M -> Translate=0 -> IAF (sv39 satp, MPP=S)
        //   commit mret @T+2:    trap_mret_commit=1 -> priv_lvl<=S (one cycle too late)
        // Masked for M-mode returns (Translate=0 is correct) and for returns to a
        // VA==PA identity region (e.g. OpenSBI->kernel @0x80200000); only bites the
        // first mret returning to a translated high kernel VA (the SBI ecall return).
        //
        // Fix (CVA6-aligned: the trap-return instruction-fetch translation must use
        // the RESTORED privilege): for the settle window between the MEM-stage mret
        // redirect and the commit-stage priv update, drive the I-MMU privilege with
        // the about-to-be-committed return privilege (mstatus.MPP, latched at the
        // redirect because csr_file clears MPP at commit). Only the M->{S,U} mret
        // case needs this; sret never has stale-M (the core is already in S during
        // sret). Off by default => baseline byte-identical.
        logic [1:0] immu_priv_eff;
        logic [1:0] immu_priv_base;
`ifdef MRET_PRIV_FETCH_FIX
        logic       mret_priv_settle_q;
        logic [1:0] mret_ret_priv_q;
        wire        mret_to_translate = trap_mret_mem & (current_priv_mode == 2'b11) & (STATUS_MPP != 2'b11);
`ifdef MRET_PRIV_FETCH_FIX2
        // ----------------------------------------------------------------------
        // MRET_PRIV_FETCH_FIX2 (2026-06-20): the v1 settle window above wedged the
        // Linux boot at sbi_ecall's post-mret return fetch (PC=0x...9158): the
        // redirected mepc fetch raised an InstrAccessFault (Translate=0 because
        // current_priv_mode was still M while priv_lvl had not yet committed), and
        // that re-trap asserted `trap`, which the v1 logic used to DISARM the
        // window (old line 887) -> next mepc fetch again sees CurPriv=M -> faults
        // again -> self-sustaining livelock. v1 also disarmed on
        // `current_priv_mode!=M`, a FIXED-latency assumption that breaks when the
        // mret waits multiple cycles at the in-order ROB head before committing.
        //
        // FIX: hold the restored-privilege window from the MEM-stage mret redirect
        // until the ACTUAL commit-stage priv update (commit_trap_mret) lands —
        // bounded by the real commit event, not a fixed cycle count, and IMMUNE to
        // the access-fault re-trap. The latched return priv (mret_ret_priv_q) is the
        // architecturally-correct post-mret privilege regardless of an intervening
        // re-trap of the same mret's own fetch. A genuinely NEW trap that supersedes
        // this mret will produce its own commit_trap (M-entry) and its own later
        // mret; the latch is cleared by THIS mret's commit_trap_mret, and a new
        // M-entry trap forces current_priv_mode=M anyway, so the mux fallback is
        // also M -> no window can wrongly feed S to an M-mode fetch.
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n) begin
                mret_priv_settle_q <= 1'b0;
                mret_ret_priv_q    <= 2'b00;
            end else if (mret_to_translate) begin
                mret_priv_settle_q <= 1'b1;        // arm: MEM-stage mret redirecting to a translating priv
                mret_ret_priv_q    <= STATUS_MPP;  // latch return priv (MPP cleared at commit)
            end else if (commit_trap_mret) begin
                mret_priv_settle_q <= 1'b0;        // normal disarm: the ACTUAL priv-commit event
            end else if (trap) begin
                // SQUASH-LEAK GUARD (lower priority than commit_trap_mret): if an
                // OLDER in-flight instruction commits a `trap` (a delayed load/store
                // access-fault or a now-deliverable interrupt) AFTER this mret armed
                // the latch but BEFORE it reaches the ROB head, the full-ROB squash
                // (rob.sv trap_flush) flushes the mret too, so commit_trap_mret never
                // fires and the latch would leak ARMED -> the M-mode trap handler's
                // fetch would be wrongly translated under stale S. Disarm here.
                // SAFE vs the v1 self-retrap livelock: the mret's OWN re-fetch-fault
                // is YOUNGER than the mret, so in-order commit fires commit_trap_mret
                // (the branch above, higher priority) BEFORE that fetch's trap can
                // reach the head -> this branch only catches the older-trap squash.
                mret_priv_settle_q <= 1'b0;
            end
        end
`else
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n) begin
                mret_priv_settle_q <= 1'b0;
                mret_ret_priv_q    <= 2'b00;
            end else if (trap) begin
                // A new trap (re-)enters M and SUPERSEDES the pending mret-return:
                // disarm so a flushed/aborted mret can never leave the window stuck
                // armed (which would wrongly feed S to the I-MMU for M-mode fetches).
                mret_priv_settle_q <= 1'b0;
            end else if (mret_to_translate) begin
                mret_priv_settle_q <= 1'b1;        // arm: MEM-stage mret redirecting to a translating priv
                mret_ret_priv_q    <= STATUS_MPP;  // latch return priv (MPP cleared at commit)
            end else if (current_priv_mode != 2'b11) begin
                mret_priv_settle_q <= 1'b0;        // disarm: priv has settled out of M (commit landed)
            end
        end
`endif
        // During the settle window present the restored privilege to the I-MMU so
        // the redirected mepc fetch translates under the correct (post-mret) priv.
        // On the redirect cycle itself use the LIVE STATUS_MPP (the flop has not
        // latched yet); on the following window cycles use the latched copy (MPP
        // has since been cleared at commit).
        assign immu_priv_base = mret_to_translate   ? STATUS_MPP      :
                               mret_priv_settle_q  ? mret_ret_priv_q :
                                                     current_priv_mode;
`else
        assign immu_priv_base = current_priv_mode;
`endif

`ifdef SRET_PRIV_FETCH
        // SRET_PRIV_FETCH (2026-09-14): sret redirects at MEM, but priv changes only when the sret
        // commits. For sret S->U the first user fetches were translated as S, and S may not execute
        // U pages -> ITLB page fault on the user entry point. xv6 livelocked there: after
        // prepare_return/userret `sret` to initcode VA 0xe4, MMU_DBG showed endless instruction page
        // faults at VA 0xe4.., the sret never committed (no PRIV 1->0), commits stopped at ~3.2M.
        // (The MRET_PRIV_FETCH_FIX comment assumed sret has no stale-priv case; S->U does.)
        // Present the return privilege U to the I-MMU from the MEM-stage redirect until the sret
        // commits, or until any trap supersedes it. ACT U-mode tests enter U via mret, so this
        // path was not covered.
        wire  sret_to_user = trap_sret_mem & inst_valid_mem & (current_priv_mode == 2'b01) & ~STATUS_SPP;
        logic sret_priv_settle_q;
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n)                          sret_priv_settle_q <= 1'b0;
            else if (trap | commit_trap_sret)      sret_priv_settle_q <= 1'b0;
            else if (sret_to_user)                 sret_priv_settle_q <= 1'b1;
        end
        assign immu_priv_eff = (sret_to_user | sret_priv_settle_q) ? 2'b00 : immu_priv_base;
`else
        assign immu_priv_eff = immu_priv_base;
`endif

        mmu #(.P(P), .TLB_ENTRIES(P.ITLB_ENTRIES), .IMMU(1))
    //These are defined inside CSR
        immu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
            .PrivilegeModeW(immu_priv_eff), .DisableTranslation(1'b0),
            // Use the stable I-walk VA while the HPTW is filling the ITLB so the
            // tlbcam writes the entry under the SAME VPN the walk translated
            // (see iptw_vaddr_stable / hptw_pcspill below). When not walking,
            // VAdr is the live fetch PC so TLB-hit fetches see zero latency.
            .VAdr({2'b00, hptw_pcspill}),
            .Size(2'b10),
            .PTE(PTE),  //From hptw
            .PageTypeWriteVal(PageType),    //From hptw
            .TLBWrite(ITLBWriteF),  //From hptw
            .TLBFlush(TLBFlush),    
            .PhysicalAddress(current_pc_if),
            .TLBMiss(ITLBMissF),
            .Cacheable(), .Idempotent(), .SelTIM(),
            .InstrAccessFaultF(instr_access_fault_if), .LoadAccessFaultM(), .StoreAmoAccessFaultM(),
            .InstrPageFaultF(instr_page_fault_if), .LoadPageFaultM(), .StoreAmoPageFaultM(),
            .LoadMisalignedFaultM(), .StoreAmoMisalignedFaultM(),
            .UpdateDA(), .CMOpM(4'b0),
            .AtomicAccessM(1'b0),.ExecuteAccessF(1'b1), .WriteAccessM(1'b0), .ReadAccessM(1'b0),
            .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW
`ifdef UCPDBG
            // UCP4: IMMU CAM-match taps unused (the freeze is a DTLB/data-side PLIC read).
            , .dbg_Matches(), .dbg_HitPageType()
`endif
            );
        
        
`ifdef IFAULT_DELIVER_FIX
            assign ITLBMissOrUpdateAF = (ITLBMissF | (P.SVADU_SUPPORTED & InstrUpdateAF)) & ~if_fault_pending_q;
`else
            assign ITLBMissOrUpdateAF = ITLBMissF | (P.SVADU_SUPPORTED & InstrUpdateAF);    //This will be sent as an input to the idau and lsu
`endif
            assign final_instr_pf_if = instr_page_fault_if | hptw_instr_page_fault;
`ifdef L2_GIVEUP_FAULT
            assign final_instr_af_if = instr_access_fault_if | hptw_instr_access_fault | icache_fetch_err_i;
`else
            assign final_instr_af_if = instr_access_fault_if | hptw_instr_access_fault;
`endif





        // ============================================
        //              IF1-IF2 Pipeline Register
        // ============================================
        
        logic if_id_reg_en_ff;
        logic if_id_reg_clr_ff;
        n_bit_reg_wo_en #(
            .n(1)
        ) if_id_reg_en_ff_inst (
            .*,
            .data_i(if_id_reg_en),
            .data_o(if_id_reg_en_ff)
        );
        n_bit_reg_wo_en #(
            .n(1)
        ) if_id_reg_clr_ff_inst (
            .*,
            .data_i(if_id_reg_clr),
            .data_o(if_id_reg_clr_ff)
        );
    
    
        if1_if2_reg_t if1_if2_bus_i, if1_if2_bus_o;
    
        assign if1_if2_bus_i = {
            corrected_pc_if1
        };
    
        // IF1-IF2 must NOT be cleared on branch_hazard - clearing it to pc=0
        // creates a phantom instruction that can enter the ROB when a stall
        // outlasts the 2-cycle delayed clear on IF2-ID. Only clear on
        // reset-like events; branch flushing is handled by IF2-ID clears.
        wire if1_if2_clr = core_halted | trap | trap_ret_mem | dbg_ret;

        n_bit_reg_wclr #(
            .n($bits(if1_if2_reg_t)) // Automatically sets width
        ) if1_if2_reg (
            .clk(clk),
            .reset_n(reset_n),
            .clear(if1_if2_clr),
            .wen(if_id_reg_en),
            .data_i(if1_if2_bus_i),
            .data_o(if1_if2_bus_o)
        );
    
        assign current_pc_if2  = if1_if2_bus_o.current_pc;
    
    
        // ============================================   
        //                Fetch Stage 2 
        // ============================================   
        logic [31:0] inst_if_ff;
    
        n_bit_reg_wclr #(
            .n(32),
            .CLR_VALUE(32'h00000013)
        ) if2_reg (
            .*,
            .data_i(inst_if),
            .data_o(inst_if_ff),
            .wen(if_id_reg_en_ff),
            .clear(if1_if2_clr)
        );
        assign inst_if2 = if_id_reg_en_ff ? inst_if : inst_if_ff;
    
    
    
        // ============================================
        //     Instruction Align and Decompress Unit
        // ============================================
        
`ifdef ZERO_INST_ILLEGAL
        // ZERO_INST_ILLEGAL (2026-09-14): an all-zero instruction word is ILLEGAL (Sail:
        // c.illegal 0x0000, mtval=0), but inst_valid_if2 = |inst treated it as a bubble and
        // the core ran straight past it (ACT ExceptionsSm-00 @0x8000425c). A zero word is
        // valid when the IADU reports a real decode (not its NOP placeholder / post-flush
        // cycle). PC 0 is excluded: an IF1-IF2 clear leaves current_pc=0 and PA 0 is never
        // executable here. Nonzero words keep the original |inst behaviour exactly.
        logic iadu_inst_real_if2;
        wire  zero_inst_real_if2 = iadu_inst_real_if2 & ~(|inst_if2_uncomp) & (corrected_pc_if2 != 64'd0);
`endif
        iadu iadu_inst (
            .clk(clk),
            .reset_n(reset_n),
            .i_misa(misa_csr_reg),
            .i_inst(inst_if2),
            .i_pc(current_pc_if2),
            .i_pc_if1(current_pc_if1),
            .i_decode_busy(~if_id_reg_en),
            .i_flush(if_id_reg_clr),
            .o_inst(inst_if2_uncomp),
            .o_is_comp(is_comp_if2),
            .o_hold(hold_pc),
            .o_pc_corrected(corrected_pc_if2),
            .o_increment_pc_by_2(increment_pc_by_2),
            .o_fetch_busy(prv_fetch_busy)
`ifdef ZERO_INST_ILLEGAL
            ,.o_inst_real(iadu_inst_real_if2)
`endif
        );
 

    
        assign pc_plus_2_if2  = corrected_pc_if2 + 2;
        assign pc_plus_4_if2  = corrected_pc_if2 + 4;
`ifdef IFAULT_DELIVER_FIX
        // ⭐ IFAULT_DELIVER_FIX (2026-09-05, additive, default-off). Instruction page/access
        // faults were NEVER delivered: (a) final_instr_pf_if is computed on the IF1 PC but
        // was packaged with the IF2 PC (one slot off), and (b) a faulting fetch has no data,
        // so `inst_valid = |inst` dropped it as a bubble. The PC then ran away through the
        // faulting region (one page walk per VA), hptw_stall froze the back-end and the core
        // wedged (u_fetch U_JUMP_UNMAPPED / S_LEAF). Silicon showed the same class as
        // scause=0x0c with sepc = stval + 4 in every userspace process.
        // Fix: (1) hold a fault seen at IF1 until the IF1->IF2 register advances, and
        // register it WITH that PC; (2) a faulting fetch is a VALID (trapping) instruction;
        // (3) once a fault is in flight, stop I-side page walks until the redirect flush.
        // Privilege-settle window: for the cycles right after a trap / trap return the
        // IMMU still checks permissions with the OLD privilege (the IC FSM already refuses
        // to issue fetches then: trap_ret_delay in rv64imac_top). A U-page ITLB hit seen
        // "from S" in that window raises a transient, meaningless fault pulse — never
        // capture it (measured: every 2nd+ U entry faulted at its first PC without this).
        logic [63:0] iptw_vaddr_stable;   // (declared here under the define; the original declaration below is ifndef'd out)
        logic [2:0] ifault_settle_q;
        always_ff @(posedge clk or negedge reset_n)
            if (!reset_n) ifault_settle_q <= 3'b0;
            else          ifault_settle_q <= {ifault_settle_q[1:0], (trap | trap_ret_mem | dbg_ret)};
        wire ifault_settle = trap | trap_ret_mem | dbg_ret | (|ifault_settle_q);
        // A walker fault belongs to the VA the walk STARTED on (iptw_vaddr_stable). After a
        // flush the walker can still finish a walk for a dead run-ahead fetch; that result
        // must not be pinned on whatever PC IF1 holds now (measured: u_fetch C faulted at
        // s_after right after the ecall's sret). TLB-hit permission faults
        // (instr_page_fault_if) are combinational on the live PC and need no check.
        wire iwalk_pc_match = (iptw_vaddr_stable[63:12] == corrected_pc_if1[63:12]);
        // While ANY walk is active the IMMU is fed the walker's latched VA (hptw_pcspill =
        // sel_hptw ? iptw_vaddr_stable : pc_if1), not the live PC — so a TLB-hit permission
        // fault raised then belongs to a stale VA (measured: D-walk for a user store while
        // the handler at s_trap was fetched -> S-mode "fault" on the U code page pinned on
        // 0x80000258). Only trust the TLB-hit fault when the walker is idle.
        wire pf_if1_raw = ((instr_page_fault_if & ~sel_hptw) | (hptw_instr_page_fault & iwalk_pc_match)) & ~ifault_settle;
`ifdef L2_GIVEUP_FAULT
        wire af_if1_raw = ((instr_access_fault_if & ~sel_hptw) | icache_fetch_err_i | (hptw_instr_access_fault & iwalk_pc_match)) & ~ifault_settle;
`else
        wire af_if1_raw = ((instr_access_fault_if & ~sel_hptw) | (hptw_instr_access_fault & iwalk_pc_match)) & ~ifault_settle;
`endif
        logic pf_if1_hold_q, af_if1_hold_q;
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n)                          begin pf_if1_hold_q <= 1'b0; af_if1_hold_q <= 1'b0; end
`ifdef IFAULT_HOLD_REDIRECT_CLR
            // IFAULT_HOLD_REDIRECT_CLR (2026-09-14): a fetch fault held for a WRONG-PATH IF1 PC
            // must not survive a branch/jump redirect (if_id_reg_clr). Otherwise the next IF1->IF2
            // advance pins it on the redirect target. ACT sv39_VA_all_ones_Smode: jalr to VA
            // 0xFFFFFFFFFFFFFFFC; the run-ahead fetch wraps to VA 0 -> PA 0 access fault held;
            // the `ret` redirects to 0x1800005dc with the hold still set -> phantom instruction
            // access fault at 0x1800005dc (probe: afraw=0 afnow=1 at pc1=0x1800005dc).
            else if (if1_if2_clr | if_id_reg_en | if_id_reg_clr)  begin pf_if1_hold_q <= 1'b0; af_if1_hold_q <= 1'b0; end
`else
            else if (if1_if2_clr | if_id_reg_en)  begin pf_if1_hold_q <= 1'b0; af_if1_hold_q <= 1'b0; end
`endif
            else begin
                if (pf_if1_raw) pf_if1_hold_q <= 1'b1;
                if (af_if1_raw) af_if1_hold_q <= 1'b1;
            end
        end
        wire pf_if1_now = pf_if1_raw | pf_if1_hold_q;
        wire af_if1_now = af_if1_raw | af_if1_hold_q;
        logic [1:0] fault_if2_q;
        n_bit_reg_wclr #(.n(2)) if1_if2_fault_reg (
            .clk(clk), .reset_n(reset_n), .clear(if1_if2_clr), .wen(if_id_reg_en),
            .data_i({af_if1_now, pf_if1_now}), .data_o(fault_if2_q));
        wire pf_if2 = fault_if2_q[0];
        wire af_if2 = fault_if2_q[1];
        // Deliver fetch faults only when the PC is non-zero OR a redirect is armed.
        // IF2-ID clear leaves corrected_pc_if2=0; without the armed gate that bubble
        // plus af_if2 was a phantom instr-access fault at boot (COMMIT #0 pc=0) before
        // ExceptionsSm reached its intentional jalr-to-PA0 coverpoint.
        wire fetch_fault_if2    = pf_if2 | af_if2;
        wire fetch_fault_deliver = fetch_fault_if2
                                 & ((corrected_pc_if2 != 64'd0) | ifault_redirect_armed_q);
`ifdef ZERO_INST_ILLEGAL
        assign inst_valid_if2 = (|inst_if2_uncomp) | fetch_fault_deliver | zero_inst_real_if2;
`else
        assign inst_valid_if2 = (|inst_if2_uncomp) | fetch_fault_deliver;
`endif
        // (declaration moved to the forward-declaration block near the top)
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n)                                     if_fault_pending_q <= 1'b0;
            else if (if1_if2_clr | if_id_reg_clr)             if_fault_pending_q <= 1'b0;
            else if (if_id_reg_en & (pf_if1_now | af_if1_now)) if_fault_pending_q <= 1'b1;
        end
`else
`ifdef ZERO_INST_ILLEGAL
        assign inst_valid_if2 = (|inst_if2_uncomp) | zero_inst_real_if2;
`else
        assign inst_valid_if2 =  |inst_if2_uncomp; // valid if not zero
`endif
`endif
    
        // ============================================
        //              IF2-ID Pipeline Register
        // ============================================
        
        if2_id_reg_t if2_id_bus_i, if2_id_bus_o;
    
        assign if2_id_bus_i = {
            corrected_pc_if2,
            is_comp_if2 ? (pc_plus_2_if2):(pc_plus_4_if2),
            inst_if2_uncomp,
            inst_valid_if2,
`ifdef IFAULT_DELIVER_FIX
            pf_if2,
            af_if2
`else
            final_instr_pf_if,
            final_instr_af_if
`endif
        };
    
        // Persistent flush flag: keeps IF2-ID cleared until the pipeline
        // actually advances (if_id_reg_en) after a flush event.  This handles
        // the case where a stall (e.g. atomic_unit_stall) outlasts the 2-cycle
        // delayed clear, which would otherwise let wrong-path instructions
        // slip from IF2 into ID.
        logic if2_id_flush_active;
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n)
                if2_id_flush_active <= 1'b0;
            else if (if_id_reg_clr)
                if2_id_flush_active <= 1'b1;   // Flush event, start clearing
            else if (if_id_reg_en)
                if2_id_flush_active <= 1'b0;   // Pipeline advanced, done
        end

        n_bit_reg_wclr #(
            .n($bits(if2_id_reg_t)) // Automatically sets width
        ) if_id_reg (
            .clk(clk),
            .reset_n(reset_n),
            .clear(if_id_reg_clr | if_id_reg_clr_ff | if2_id_flush_active),
            .wen(if_id_reg_en),
            .data_i(if2_id_bus_i),
            .data_o(if2_id_bus_o)
        );

        bit instr_pf_id;
        bit instr_af_id;
       
        assign instr_af_id    = if2_id_bus_o.final_instr_af;
        assign instr_pf_id    = if2_id_bus_o.final_instr_pf; 
        assign current_pc_id  = if2_id_bus_o.current_pc;
        assign pc_plus_4_id   = if2_id_bus_o.pc_plus_4;
        assign inst_id        = if2_id_bus_o.inst;
        assign inst_valid_id  = if2_id_bus_o.inst_valid;
    
        // // Track if instruction is fresh (just loaded) or stale (held from stall)
        // // This prevents re-allocating the same instruction to ROB multiple times
        // logic if_id_reg_en_prev;
        // logic inst_is_fresh_id;
    
        // always_ff @(posedge clk, negedge reset_n) begin
        //     if (~reset_n) begin
        //         if_id_reg_en_prev <= 1'b0;
        //     end else begin
        //         if_id_reg_en_prev <= if_id_reg_en;
        //     end
        // end
    
        // // Instruction is fresh if IF-ID register was enabled in previous cycle
        // // This means a new instruction was loaded, not held
        // assign inst_is_fresh_id = if_id_reg_en_prev | if_id_reg_clr | if_id_reg_clr_ff;
    
        // ============================================
        //                Decode Stage
        // ============================================
    
        // Giving descriptive names to field of instructions 
        logic [4:0]  rd_id;
        logic [6:0]  fun7_id;
        logic [2:0]  fun3_id;
        logic [11:0] fun12_id;
    
        // additional signal has been added trap_ret
        logic [4:0] func5_id;
        // sha selector has been added 
        logic [4:0] sha_sel_id;
    
        // AMO Operation
        logic [4:0] amo_op_id, amo_op_exe, amo_op_mem;
    
        assign rs1_id      = inst_id[19:15];
        assign rs2_id      = inst_id[24:20];
        assign rd_id       = inst_id[11:7] ;
        assign fun3_id     = inst_id[14:12];
        assign fun7_id     = inst_id[31:25];
        assign opcode_id   = inst_id[6:0];
        assign csr_addr_id = inst_id[31:20];
        assign fun12_id    = inst_id[31:20];
    
        // these additional assignments are for AES 
        assign func5_id    = inst_id[29:25];
        // sha selector has been extracted 
        assign sha_sel_id  = rs2_id;
        assign amo_op_id   = fun7_id[6:2]; // Extract AMO funct5
    
    
        assign csr_inst_id    = sys_inst_id & ~(fun3_id == 0);
        // Zicsr: only CSRRS/CSRRC (fun3[1]=1) skip the write when rs1=x0, and only CSRRSI/CSRRCI
        // when uimm=0. CSRRW/CSRRWI always write — `csrw satp, zero` must clear satp.
        assign csr_en_id      = csr_inst_id & ~((fun3_id[1] & rs1_id  == 0) | (fun3_id[2] & fun3_id[1] & imm_id==0));
        assign ecall_inst_id  = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h000);
        assign ebreak_inst_id = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h001);
        assign mret_inst_id   = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h302);
        assign sret_inst_id   = sys_inst_id & (fun3_id == 0) & (fun12_id == 12'h102);
        assign wfi_inst_id    = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h105);
        logic sfencevma_id;
        assign sfencevma_id   = sys_inst_id &  (fun3_id == 0) &  (fun7_id == 7'b0001001);
        logic fencei_id;
        assign fencei_id      = (opcode_id == 7'b0001111) & (fun3_id == 3'b001);
`ifdef XRET_PRIV_ILLEGAL
        // XRET_PRIV_ILLEGAL (2026-09-14): mret below M, and sret in U (or in S with TSR=1),
        // are illegal instructions. Decode them as illegal in ID and keep trap_*ret_id low, so
        // the MEM-stage xRET redirect (epc = trap_mret_mem ? mepc : sepc) cannot fire for them.
        // Before: ACT S-00 `mret` in S-mode at 0x80002d38 redirected to mepc (0x80002d14) ahead
        // of its illegal-instruction trap (Sail: scause=2, stval=0x30200073, sepc=0x80002d38).
        wire xret_priv_illegal_id = (mret_inst_id & (current_priv_mode != 2'b11))
                                  | (sret_inst_id & ((current_priv_mode == 2'b00) |
                                                     ((current_priv_mode == 2'b01) & STATUS_TSR)));
        assign trap_mret_id    = mret_inst_id & ~xret_priv_illegal_id;
        assign trap_sret_id    = sret_inst_id & ~xret_priv_illegal_id;
`else
        assign trap_mret_id    = mret_inst_id;
        assign trap_sret_id    = sret_inst_id;
`endif
        assign is_mul_id      = r_type_id   & fun7_id[0] & ~|fun7_id[6:1]    & ~fun3_id[2];
        assign is_div_id      = r_type_id   & fun7_id[0] & ~|fun7_id[6:1]    &  fun3_id[2];

        // ---- Invalid sub-encoding detection (funct3/funct7 validation) ----
        logic invalid_encoding_id;
        always_comb begin
            invalid_encoding_id = 1'b0;
            case (opcode_id)
                7'b0110011: begin // R-type (OP)
                    case (fun7_id)
                        7'h00: ; // ADD, SLL, SLT, SLTU, XOR, SRL, OR, AND — all funct3 valid
                        7'h01: ; // MUL, MULH, MULHSU, MULHU, DIV, DIVU, REM, REMU — all funct3 valid
                        7'h20: if (fun3_id != 3'b000 && fun3_id != 3'b101) // SUB (f3=0), SRA (f3=5) only
                                   invalid_encoding_id = 1'b1;
                        default: invalid_encoding_id = 1'b1;
                    endcase
                end
                7'b0111011: begin // OP-32 (R-type word)
                    case (fun7_id)
                        7'h00: if (fun3_id != 3'b000 && fun3_id != 3'b001 && fun3_id != 3'b101) // ADDW, SLLW, SRLW
                                   invalid_encoding_id = 1'b1;
                        7'h01: if (fun3_id == 3'b001 || fun3_id == 3'b010 || fun3_id == 3'b011) // MULW(0), DIVW(4), DIVUW(5), REMW(6), REMUW(7)
                                   invalid_encoding_id = 1'b1;
                        7'h20: if (fun3_id != 3'b000 && fun3_id != 3'b101) // SUBW (f3=0), SRAW (f3=5)
                                   invalid_encoding_id = 1'b1;
                        default: invalid_encoding_id = 1'b1;
                    endcase
                end
                7'b0010011: begin // I-type ALU (OP-IMM)
                    case (fun3_id)
                        3'b001: if (fun7_id[6:1] != 6'b000000) // SLLI — top 6 bits must be 0
                                    invalid_encoding_id = 1'b1;
                        3'b101: if (fun7_id[6:1] != 6'b000000 && fun7_id[6:1] != 6'b010000) // SRLI/SRAI
                                    invalid_encoding_id = 1'b1;
                        default: ; // ADDI, SLTI, SLTIU, XORI, ORI, ANDI — any immediate
                    endcase
                end
                7'b0011011: begin // OP-IMM-32 (I-type word)
                    case (fun3_id)
                        3'b000: ; // ADDIW — any immediate
                        3'b001: if (fun7_id != 7'b0000000) // SLLIW
                                    invalid_encoding_id = 1'b1;
                        3'b101: if (fun7_id != 7'b0000000 && fun7_id != 7'b0100000) // SRLIW/SRAIW
                                    invalid_encoding_id = 1'b1;
                        default: invalid_encoding_id = 1'b1; // Only f3=0,1,5 valid
                    endcase
                end
                7'b0000011: begin // LOAD
                    if (fun3_id == 3'b111) // No load with funct3=7
                        invalid_encoding_id = 1'b1;
                end
                7'b0100011: begin // STORE
                    if (fun3_id != 3'b000 && fun3_id != 3'b001 && fun3_id != 3'b010 && fun3_id != 3'b011) // SB, SH, SW, SD
                        invalid_encoding_id = 1'b1;
                end
                7'b1100011: begin // BRANCH
                    if (fun3_id == 3'b010 || fun3_id == 3'b011) // Only 0,1,4,5,6,7 valid
                        invalid_encoding_id = 1'b1;
                end
                7'b1110011: begin // SYSTEM
                    if (fun3_id == 3'b100) // f3=4 not valid
                        invalid_encoding_id = 1'b1;
                    if (fun3_id == 3'b000) begin // ECALL/EBREAK/MRET/SRET/WFI/SFENCE.VMA
                        if (fun12_id != 12'h000 && fun12_id != 12'h001 &&
                            fun12_id != 12'h302 && fun12_id != 12'h102 && fun12_id != 12'h105 &&
                            fun7_id != 7'b0001001) // exclude SFENCE.VMA (fun7=0001001, rs2/rs1 variable)
                            invalid_encoding_id = 1'b1;
                        // AUDIT-FIX CORE-B6 (cvw controller.sv:217 PFunctD requires
                        // rd==0; privdec.sv:61 requires rs1==0): ECALL/EBREAK/MRET/
                        // SRET/WFI must have rd==0 and rs1==0 — a non-zero field is an
                        // illegal encoding. SFENCE.VMA (fun7=0001001) is excluded (it
                        // legitimately uses rs1=vaddr, rs2=asid).
                        if ((fun12_id == 12'h000 || fun12_id == 12'h001 ||
                             fun12_id == 12'h302 || fun12_id == 12'h102 ||
                             fun12_id == 12'h105) &&
                            (rd_id != 5'b0 || rs1_id != 5'b0))
                            invalid_encoding_id = 1'b1;
                    end
                end
                7'b0101111: begin // AMO
                    if (fun3_id != 3'b010 && fun3_id != 3'b011) // Only .W (f3=2) and .D (f3=3)
                        invalid_encoding_id = 1'b1;
                end
                7'b0001111: begin // MISC-MEM: FENCE (f3=000), FENCE.I (f3=001) valid; others reserved
                    if (fun3_id != 3'b000 && fun3_id != 3'b001)
                        invalid_encoding_id = 1'b1;
                end
                default: ; // decode_control.sv already flags unknown opcodes
            endcase
        end
    
        assign reg_write_id_  = sys_inst_id ? csr_inst_id : reg_write_id; 
    
        logic [63:0] reg_rdata1, reg_rdata2;            // changed to 64 bits!
        logic [63:0] rf_rdata1, rf_rdata2;              
        assign dbg_gpr_rdata = reg_rdata1;
    
        logic dbg_gpr_write;
        assign dbg_gpr_write = dbg_ar_en & dbg_ar_wr & 
                               (dbg_ar_ad>= 32'h1000 && dbg_ar_ad <= 32'h101f);
    
    
        // Track whether current EXE instruction has been inserted into RST
        // This ensures we insert exactly once per instruction, handling both:
        // - Load hazard: exe_mem_reg_en oscillates, but we only insert once
        // - Div conflict: stalled for many cycles, insert when conflict clears
        logic exe_inserted;
        logic valid_exe_to_rst;

        assign valid_exe_to_rst = inst_valid_exe & ~exe_mem_reg_clr & exe_mem_reg_en & ~exe_inserted;

        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n)
                exe_inserted <= 1'b0;
            else if (id_exe_reg_en)
                exe_inserted <= 1'b0;  // New instruction arriving at EXE, reset flag
            else if (valid_exe_to_rst)
                exe_inserted <= 1'b1;  // We inserted it, set flag
        end

        // regsiter status table (decode stage)
        rst #(
            .ROB_DEPTH(ROB_DEPTH)
        )   rst_inst (
            .clk(clk),
            .reset_n(reset_n),
            .rs1_id(rs1_id),
            .rs2_id(rs2_id),
            // .rd_id(rd_id),
            // .valid_id(inst_valid_id & ~id_exe_reg_clr & id_exe_reg_en),
            // .reg_write_id(reg_write_id_),
            // .rob_id_id(next_rob_id),
            .rd_exe(rd_exe),
            .valid_exe(valid_exe_to_rst),
            .reg_write_exe(reg_write_exe),
            .rob_id_exe(rob_id_exe),
    
            .commit_reg(commit_reg),
            .commit_rd(commit_rd),
            .commit_rob_id  (commit_rob_id  ),
            .flush_rst(flush_rst),
            .flush_reg_id(flush_reg_id),
            .flush_rob_id(rob_id_mem),
            .rob_head(rob_head),
            .trap_flush(trap),
            .rs1_rob_id(rs1_rob_id),
            .rs2_rob_id(rs2_rob_id),
            .rs1_valid(rst_rs1_valid),
            .rs2_valid(rst_rs2_valid)
`ifdef FWD_GEN_FIX
            ,.gen_exe (fwdgen_exe_w),
            .rs1_gen (fwdgen_rs1_w),
            .rs2_gen (fwdgen_rs2_w)
`endif
        );
    
        // register file (decode stage)
        reg_file reg_file_inst (
            .clk         (clk        ),
            .reset_n     (reset_n    ),
            .reg_write   (core_halted? dbg_gpr_write  : commit_reg),
            .raddr1      (core_halted? dbg_ar_ad[4:0] : rs1_id),
            .raddr2      (rs2_id),
            .waddr       (core_halted? dbg_ar_ad[4:0] : commit_rd),
            .wdata       (core_halted? dbg_ar_do      : commit_data),
            .rdata1      (rf_rdata1),
            .rdata2      (rf_rdata2)
        );
    
        // TODO: final rs1 rs2 data after considering RST (decode stage)
`ifdef ROBRD_POISON
        // RED GATE (2026-08-08) — SIM-ONLY. Never synthesise.
        // ROBRD_UNSAFE_CHECK proved the window (sel=0 & !rst_valid & !rob_ready) is REACHABLE:
        // 68/70 sims, 5-27 times each. But it stayed 70/70 GREEN because in a short test from
        // reset the not-yet-complete entry's stale .rd_data is almost always 0 (ROB allocation,
        // rob.sv:523-538, never clears .rd_data), so the wrong operand coincides with the right
        // one. Under Linux every slot holds a live pointer instead -- which is the silicon
        // symptom (a plausible foreign frame pointer, 0x603AE0).
        //
        // THIS GATE removes the coincidence: serve a DISTINCTIVE value in exactly the unsafe
        // case, changing nothing else. Then
        //   70/70 still GREEN => the operand is never actually consumed => window is BENIGN and
        //                        no RTL edit is justified (the discipline that killed WBSTALE);
        //   tests FAIL        => the operand IS consumed unguarded => the hazard is REAL and a
        //                        stall/ready-check fix is warranted (red-before-green satisfied).
        assign reg_rdata1 = rst_rs1_valid ? rf_rdata1
                          : (rob_rs1_ready ? rob_rs1_data : 64'hDEADBEEFDEADBEEF);
        assign reg_rdata2 = rst_rs2_valid ? rf_rdata2
                          : (rob_rs2_ready ? rob_rs2_data : 64'hDEADBEEFDEADBEEF);
`else
        assign reg_rdata1 = rst_rs1_valid ? rf_rdata1 : rob_rs1_data;
        assign reg_rdata2 = rst_rs2_valid ? rf_rdata2 : rob_rs2_data;
`endif
    
        // Immediate unit (decode stage_)
        imm_gen imm_gen_inst (
            .inst(inst_id[31:7]),
            .j_type(jal_id),
            .b_type(branch_id),
            .s_type(mem_write_id),
            .lui(lui_id),
            .auipc(auipc_id),
            .csr_inst(csr_inst_id),
            .imm(imm_id)
        );
    
       // changed to 64 bits wide!
    
       // Forwarding mux for rd1 (decode stage) - 5-way mux using always_comb
       // Selects from: register file, EXE result, MEM result, WB result, ROB data
       // Priority: EXE > MEM > WB > ROB (if !rst_valid) > RegFile
        always_comb begin
            case (forward_rd1_id)
                3'b000: reg_rdata1_id = reg_rdata1;           // No forwarding - use register file
                3'b001: reg_rdata1_id = result_exe;           // Forward from EXE stage (just computed)
                3'b010: reg_rdata1_id = result_mem;  // Forward from MEM stage
                3'b011: reg_rdata1_id = reg_wdata_wb;         // Forward from WB stage
                3'b100: reg_rdata1_id = rob_rs1_data;         // Forward from ROB
                default: reg_rdata1_id = reg_rdata1;
            endcase
        end
    
        // Forwarding mux for rd2 (decode stage) - 5-way mux using always_comb
        // Selects from: register file, EXE result, MEM result, WB result, ROB data
        // Priority: EXE > MEM > WB > ROB (if !rst_valid) > RegFile
        always_comb begin
            case (forward_rd2_id)
                3'b000: reg_rdata2_id = reg_rdata2;           // No forwarding - use register file
                3'b001: reg_rdata2_id = result_exe;           // Forward from EXE stage (just computed)
                3'b010: reg_rdata2_id = result_mem;  // Forward from MEM stage
                3'b011: reg_rdata2_id = reg_wdata_wb;         // Forward from WB stage
                3'b100: reg_rdata2_id = rob_rs2_data;         // Forward from ROB
                default: reg_rdata2_id = reg_rdata2;
            endcase
        end
    
        logic rob_read_stall;
        assign rob_read_stall = (forward_rd1_id == 3'b100 && !rob_rs1_ready) |
                                (forward_rd2_id == 3'b100 && !rob_rs2_ready);

`ifdef IDMOVE_CHECK
        // =============================================================================
        // IDMOVE_CHECK (2026-08-08) — SIM-ONLY CALIBRATION. Never synthesise.
        //
        // Cycle 39 (IDSTAB) reports "the ID operand differed between the instruction's FIRST
        // and LAST ID cycle". Before flying that on silicon I must know the BASELINE RATE in
        // sim, because an operand legitimately changes at ID as forwarding becomes available:
        // a producer marches EXE->MEM->WB->regfile and forward_rd1_id is recomputed every
        // cycle. If movement is common and benign here, then `bad>0` on silicon is NOT by
        // itself evidence of a defect, and IDSTAB must be read on the VALUE/source, not the
        // count. Measuring the null distribution is part of building the instrument.
        //
        // Counts cycles where the instruction is HELD at ID (id_exe_reg_en==0) and the
        // operand changes from the previous cycle. Reports how often the *select* changed
        // too, which separates "a forward arrived" (expected) from "the same source produced
        // a different value" (not expected).
        // =============================================================================
        logic [63:0] idm_prev_val;
        logic [2:0]  idm_prev_sel;
        logic        idm_prev_vld;
        integer      idm_moves, idm_moves_selsame, idm_shown;
        always_ff @(posedge clk or negedge reset_n) begin
          if (!reset_n) begin
            idm_prev_val <= 64'd0; idm_prev_sel <= 3'd0; idm_prev_vld <= 1'b0;
            idm_moves <= 0; idm_moves_selsame <= 0; idm_shown <= 0;
          end else begin
            if (inst_valid_id && !id_exe_reg_en && !id_exe_reg_clr) begin
              if (idm_prev_vld && (reg_rdata1_id != idm_prev_val)) begin
                idm_moves <= idm_moves + 1;
                if (forward_rd1_id == idm_prev_sel) begin
                  idm_moves_selsame <= idm_moves_selsame + 1;
                  if (idm_shown < 8) begin
                    idm_shown <= idm_shown + 1;
                    $display("[IDMOVE_SAMESEL] pc=%h sel=%0d %h -> %h (value changed under a FIXED select)",
                             current_pc_id, forward_rd1_id, idm_prev_val, reg_rdata1_id);
                  end
                end
              end
              idm_prev_val <= reg_rdata1_id; idm_prev_sel <= forward_rd1_id; idm_prev_vld <= 1'b1;
            end else begin
              idm_prev_vld <= 1'b0;   // instruction advanced; next hold starts a fresh compare
            end
          end
        end
        final $display("[IDMOVE_TOTAL] moves=%0d same_sel=%0d", idm_moves, idm_moves_selsame);
`endif

`ifdef ROBRD_UNSAFE_CHECK
        // =============================================================================
        // ROBRD_UNSAFE_CHECK (2026-08-08) — SIM-ONLY REACHABILITY PROBE. Never synthesise.
        //
        // THE WINDOW BEING TESTED. `reg_rdata1` (line ~2880) is
        //     rst_rs1_valid ? rf_rdata1 : rob_rs1_data
        // and forwarding case 3'b000 ("no forwarding") feeds straight off it. So with
        // rst_rs1_valid==0 the operand comes from rob_rs1_data — and NOTHING checks
        // rob_rs1_ready on that route: rob_read_stall consults it ONLY for sel==3'b100.
        //
        // Why the data is not merely "not ready" but ACTIVELY WRONG: ROB allocation
        // (rob.sv:523-538) writes .valid/.complete/.gen/.rd/.pc/.inst but NEVER clears
        // .rd_data. An allocated-but-incomplete entry therefore still holds the PREVIOUS
        // OCCUPANT's result — a real architectural value from ~ROB_DEPTH instructions ago.
        // That is precisely the shape of the silicon symptom (a plausible foreign frame
        // pointer, 0x603AE0), and it explains why a committed-slot story could not: a
        // COMMITTED slot is zeroed (rob.sv:703), so it would read 0, not a pointer.
        //
        // THIS PROBE ONLY ASKS: does the window ever occur? It changes NO behaviour.
        //   count == 0 => the window is unreachable, the whole hypothesis is DEAD, and no
        //                 RTL edit is justified (same discipline that killed WBSTALE).
        //   count > 0  => the hazard is LIVE and a red gate can be built on it.
        // Report the RATE too: rare-but-nonzero is exactly the profile of a ~1-in-2-boot
        // silicon fault, whereas a huge count would mean it is benign by construction.
        // =============================================================================
        integer robrd_unsafe_cnt, robrd_shown;
        always_ff @(posedge clk or negedge reset_n) begin
          if (!reset_n) begin
            robrd_unsafe_cnt <= 0; robrd_shown <= 0;
          end else if (inst_valid_id && (forward_rd1_id == 3'b000)
                       && !rst_rs1_valid && !rob_rs1_ready) begin
            robrd_unsafe_cnt <= robrd_unsafe_cnt + 1;
            if (robrd_shown < 8) begin
              robrd_shown <= robrd_shown + 1;
              $display("[ROBRD_UNSAFE] pc=%h rs1_rob_id=%0d stale_rd_data=%h (entry allocated, NOT complete)",
                       current_pc_id, rs1_rob_id, rob_rs1_data);
            end
          end
        end
        final $display("[ROBRD_UNSAFE_TOTAL] %0d", robrd_unsafe_cnt);
`endif
    
`ifdef STFWD_STALL
        // ====================================================================
        // STFWD_STALL (2026-06-19) — FUNCTIONAL fix for the silicon *w->sd
        // store-data high-word drop (the Linux login blocker).
        //
        // PINNED SILICON BUG: a `*w` op (sext.w/addiw/addw/sllw — sign-extends a
        // 32-bit result to 64-bit, high word = 0xffffffff for bit31=1) whose
        // result is forwarded BACK-TO-BACK into a `sd` (64-bit store) loses its
        // high 32 bits on silicon — the store lands 0x0000_0000_XXXXXXXX instead
        // of 0xffff_ffff_XXXXXXXX. A 4-nop GAP, or a full `li` producer, is
        // correct. The high word [63:32] is alu.sv's 32-fanout replication of the
        // *w sign bit; on the combinational EXE->ID store-data forward
        // (reg_rdata2_id = result_exe, line 1149) it does NOT settle within the
        // back-to-back cycle when captured at reg_rdata2_exe, while the low word
        // (a direct ALU output) does. The prior STDATFWFIX / STFWD_HIWORD_FIX are
        // placement-only (dont_touch buffers) and INSUFFICIENT — the drop
        // persists on silicon because they do not give the high word a settled
        // cycle, they only re-route the same single-cycle combinational forward.
        //
        // FIX (option a — the robust functional fix): when the store in ID takes
        // its store-data (rs2) via the EXE-result forward (forward_rd2_id==001)
        // AND the producer in EXE is a *w op (is_word_exe), STALL the store one
        // cycle by OR-ing into rob_stall_id. rob_stall_id freezes IF/ID/PC and
        // clears the id_exe register (a bubble into EXE), while exe_mem_reg_en is
        // NOT gated by rob_stall_id — so the *w producer advances to MEM. Next
        // cycle the store reads rs2 from the SETTLED MEM-forward
        // (forward_rd2_id==010 -> result_mem, a pipe register) or the regfile,
        // exactly mirroring the working "4-nop gap" / `li` cases. This is a pure
        // one-cycle, self-clearing bubble (is_word_exe for that producer is gone
        // once it leaves EXE), so it cannot deadlock and does not perturb AMO or
        // normal (non-*w) stores. Unlike the placement fixes it CHANGES CYCLE
        // TIMING, so it is directly verifiable in zero-delay simulation.
        logic stfwd_wsd_hazard;
        assign stfwd_wsd_hazard = mem_write_id
                                & (forward_rd2_id == 3'b001)
                                & is_word_exe;
`ifdef STFWD_AUIPC_SETTLE
        // STFWD_AUIPC_SETTLE (2026-07-30): silicon-observed — the auipc/lui result is
        // partially corrupted (off-by-imm) when EXE->ID forwarded to a dependent NON-load
        // (GCC %pcrel_hi/%pcrel_lo: `auipc a0; addi a0,a0,off`), yielding a misaligned
        // address -> misalign wedge in __alloc_pages+0x19c. STFWD_LD_SETTLE bubbles only
        // the LOAD-base case (mem_to_reg_id); this bubbles the auipc->ALU forward too, so
        // the dependent reads the SETTLED MEM-forward next cycle. Self-clearing 1-cycle
        // bubble (auipc_exe gone once it leaves EXE) -> no deadlock. Value-exact.
        logic stfwd_auipc_hazard;
        assign stfwd_auipc_hazard = auipc_exe & ((forward_rd1_id == 3'b001) | (forward_rd2_id == 3'b001));
`else
        wire stfwd_auipc_hazard = 1'b0;
`endif
`ifdef STFWD_LD_SETTLE
        // STFWD_LD_SETTLE (2026-07-29): the SAME unsettled single-cycle EXE->ID forward
        // (reg_rdata1_id = result_exe, data_path.sv:1527) also drops on silicon when a
        // LOAD forwards its BASE (rs1) from an EXE producer: auipc a5 -> lw a5,off(a5)
        // (GCC %pcrel_hi/%pcrel_lo) -- the exact fault at slab_post_alloc_hook/prep_new_page
        // (golden-truth: base a5 came up stale/0). The wsd guard above covers only store-
        // DATA *w; extend the settle-stall to the load-base forward. Self-clearing 1-cycle
        // bubble -> the load reads its base from the SETTLED MEM-forward (result_mem) next
        // cycle, mirroring the working 4-nop-gap / li cases. Value-exact, sim-verifiable.
        logic stfwd_ld_base_hazard;
        assign stfwd_ld_base_hazard = mem_to_reg_id & (forward_rd1_id == 3'b001);
`ifdef RED_NO_LDBASE
        // RED_NO_LDBASE (2026-07-29, gate-SDF auipc-drop repro ONLY): disable JUST
        // the load-base settle-stall while keeping STFWD_LD_SETTLE (load_unit store-
        // forward fix) and everything else identical. Reproduces the buggy pre-fix
        // design (matches the cvw_iadufix dcp, which was built before this stall
        // existed). Inert in every normal build — never define RED_NO_LDBASE except
        // for the isolated RED gate-level synth. GREEN = do not define it.
        assign rob_stall_id = rob_stall | (csr_inst_id & ~rob_empty) | rob_read_stall | stfwd_auipc_hazard
                            | stfwd_wsd_hazard;
`else
        assign rob_stall_id = rob_stall | (csr_inst_id & ~rob_empty) | rob_read_stall | stfwd_auipc_hazard
                            | stfwd_wsd_hazard | stfwd_ld_base_hazard;
`endif
`else
        assign rob_stall_id = rob_stall | (csr_inst_id & ~rob_empty) | rob_read_stall | stfwd_auipc_hazard
                            | stfwd_wsd_hazard;
`endif
`else
        assign rob_stall_id = rob_stall | (csr_inst_id & ~rob_empty) | rob_read_stall | stfwd_auipc_hazard;
`endif
        assign rob_id_id   = next_rob_id;

        `ifdef SIM_DEBUG
        // DEBUG: track CSR stall behavior with ebreak-triggered watch window
        integer dp_cyc;
        integer dp_ebreak_watch;
        always @(posedge clk or negedge reset_n) begin
            if (!reset_n) begin
                dp_cyc <= 0;
                dp_ebreak_watch <= 0;
            end else begin
                dp_cyc <= dp_cyc + 1;
                // Start watch window when ebreak enters ID stage
                if (ebreak_inst_id & inst_valid_id & ~id_exe_reg_clr)
                    dp_ebreak_watch <= 30;
                else if (dp_ebreak_watch > 0)
                    dp_ebreak_watch <= dp_ebreak_watch - 1;
            end
        end
        always @(posedge clk) begin
            // Print pipeline state in ebreak watch window
            if (dp_ebreak_watch > 0)
                $display("PIPE_DBG cyc=%0d: pc_id=%h pc_exe=%h pc_mem=%h v_id=%b v_exe=%b v_mem=%b csr_en_mem=%b rob_empty=%b rob_ins=%b id_exe_en=%b id_exe_clr=%b exe_mem_en=%b exe_mem_clr=%b trap=%b ew=%0d", dp_cyc, current_pc_id, current_pc_exe, current_pc_mem, inst_valid_id, id_exe_bus_o.inst_valid, inst_valid_mem, csr_en_mem, rob_empty, rob_insert_id, id_exe_reg_en, id_exe_reg_clr, exe_mem_reg_en, exe_mem_reg_clr, trap, dp_ebreak_watch);
        end
        `endif

        // ============================================
        //             ID-EXE Pipeline Register
        // ============================================
        
        id_exe_reg_t id_exe_bus_i, id_exe_bus_o;
    
        assign id_exe_bus_i = {
            // data signals 
            current_pc_id, // 64
            pc_plus_4_id,  // 64
            rs1_id,        // 64
            rs2_id,
            rd_id, 
            fun3_id,
            fun7_id, 
            func5_id,
            sha_sel_id,
            amo_op_id, // Added
            opcode_id,
            reg_rdata1_id,
            reg_rdata2_id,
            imm_id,
            csr_addr_id,
            rob_id_id,
            // control signals
            reg_write_id_,
            mem_write_id,
            mem_to_reg_id, 
            branch_id,
            alu_src_id,
            jump_id,
            lui_id,
            auipc_id,
            jal_id,
            alu_op_id,
            csr_inst_id,
            csr_en_id,
            trap_mret_id,
            trap_sret_id,
            is_atomic_id,
            is_mul_id, 
            is_div_id,
            ecall_inst_id,
`ifdef SYS_TW_TVM_TRAP
            // AUDIT-FIX CORE-B5 (cvw privdec.sv:79,82-84): WFI traps illegal when
            // mstatus.TW=1 and priv<M; SFENCE.VMA traps illegal when mstatus.TVM=1
            // in S-mode. current_priv_mode (committed priv) is exact here because
            // priv transitions flush the pipeline. Not a Linux-boot blocker (Linux
            // runs with TW=0/TVM=0); conformance/virtualization fix, gated.
            illegal_inst_id | invalid_encoding_id
`ifdef ZERO_INST_ILLEGAL
              | (inst_id == 32'd0)   // all-zero word: illegal (bubbles are masked by inst_valid in MEM)
`endif
              | (wfi_inst_id   & STATUS_TW  & (current_priv_mode != 2'b11))
`ifdef XRET_PRIV_ILLEGAL
              | xret_priv_illegal_id
`endif
`ifdef WFI_U_ILLEGAL
              // WFI_U_ILLEGAL (2026-09-14): with S-mode implemented, WFI in U-mode raises
              // illegal-instruction (Priv spec §3.1.6.5; ACT InterruptsU-00 wfi @0x80000770).
              | (wfi_inst_id   & (current_priv_mode == 2'b00))
`endif
              | (sfencevma_id  & STATUS_TVM & (current_priv_mode == 2'b01)),
`else
            illegal_inst_id | invalid_encoding_id
`ifdef ZERO_INST_ILLEGAL
              | (inst_id == 32'd0)
`endif
            ,
`endif
            inst_valid_id,
            ebreak_inst_id,
            is_montgomery_id,
            is_word_id,
            inst_id,
            instr_pf_id,
            instr_af_id,
            sfencevma_id,
            fencei_id
        };

    n_bit_reg_wclr #(
        .n($bits(id_exe_reg_t))
    ) id_exe_reg (
        .clk(clk),
        .reset_n(reset_n),
        .clear(id_exe_reg_clr),
        .wen(id_exe_reg_en),
        .data_i(id_exe_bus_i),
        .data_o(id_exe_bus_o)
    );

    bit instr_pf_exe;
    bit instr_af_exe;
    assign instr_pf_exe = id_exe_bus_o.final_instr_pf;
    assign instr_af_exe = id_exe_bus_o.final_instr_af;
    // data signals 
    assign current_pc_exe  = id_exe_bus_o.current_pc; // 64
    assign pc_plus_4_exe   = id_exe_bus_o.pc_plus_4;  // 64
    assign rs1_exe         = id_exe_bus_o.rs1;     // 5
    assign rs2_exe         = id_exe_bus_o.rs2;
    assign rd_exe          = id_exe_bus_o.rd; 
    assign fun3_exe        = id_exe_bus_o.fun3;
    assign fun7_exe        = id_exe_bus_o.fun7;
    // additional signals are being added for AES 
    assign func5_exe       = id_exe_bus_o.fun5;
    assign sha_sel_exe     = id_exe_bus_o.sha_sel;
    assign amo_op_exe      = id_exe_bus_o.amo_op; // Added
    assign opcode_exe      = id_exe_bus_o.opcode;    

    assign reg_rdata1_exe  = id_exe_bus_o.reg_rdata1;
    assign reg_rdata2_exe  = id_exe_bus_o.reg_rdata2;
    assign imm_exe         = id_exe_bus_o.imm;
    assign csr_addr_exe    = id_exe_bus_o.csr_addr;

    // control signals
    assign reg_write_exe     = id_exe_bus_o.reg_write;
    assign mem_write_exe     = id_exe_bus_o.mem_write;

`ifdef STADDR_POISON
    // =============================================================================
    // STADDR_POISON (2026-08-08) — SIM-ONLY GATE-POWER CHECK. Never synthesise.
    //
    // THE QUESTION, asked BEFORE cycle 40 names a stage: does the 70/70 riscv-dv suite have ANY
    // power to detect a wrong STORE BASE? If it does not, then no fix at that stage can ever be
    // red-before-green validated with this gate, and I must build a directed test FIRST --
    // knowing that now costs 2 minutes, discovering it after cycle 40 costs a wasted cycle.
    //
    // Models the silicon defect exactly: every Nth STORE gets its base offset by +0x290, the
    // measured delta. Only stores are touched, so a failure cannot be blamed on collateral
    // corruption of unrelated ALU results (which is what poisoning reg_rdata1_exe wholesale
    // would have done, and would have given a FALSE "the suite has power" answer).
    //   70/70 RED   => the suite detects wrong store addresses; it can gate a fix.
    //   70/70 GREEN => COVERAGE GAP confirmed; the suite is blind here and a directed test
    //                  (riscv-dv/custom_tests/plan_e/stld_roundtrip.S) becomes the gate.
    // =============================================================================
    integer stp_cnt, stp_hits;
    always_ff @(posedge clk or negedge reset_n) begin
      if (!reset_n) begin stp_cnt <= 0; stp_hits <= 0; end
      else if (mem_write_exe && exe_mem_reg_en) begin
        stp_cnt <= stp_cnt + 1;
        if (stp_cnt % `STADDR_POISON_EVERY == 0) begin
          stp_hits <= stp_hits + 1;
          if (stp_hits < 4)
            $display("[STADDR_POISON] store #%0d at pc=%h base poisoned +0x290", stp_cnt, current_pc_exe);
        end
      end
    end
    final $display("[STADDR_POISON_TOTAL] stores=%0d poisoned=%0d", stp_cnt, stp_hits);
    wire stp_now = mem_write_exe && (stp_cnt % `STADDR_POISON_EVERY == 0);
`endif
    assign mem_to_reg_exe    = id_exe_bus_o.mem_to_reg;
    assign branch_exe        = id_exe_bus_o.branch;
    assign alu_src_exe       = id_exe_bus_o.alu_src;
    assign jump_exe          = id_exe_bus_o.jump;
    assign lui_exe           = id_exe_bus_o.lui; 
    assign auipc_exe         = id_exe_bus_o.auipc;
    assign jal_exe           = id_exe_bus_o.jal;
    assign alu_op_exe        = id_exe_bus_o.alu_op;
    assign csr_inst_exe      = id_exe_bus_o.csr_inst;
    assign csr_en_exe        = id_exe_bus_o.csr_en;
    assign trap_mret_exe     = id_exe_bus_o.trap_mret;
    assign trap_sret_exe     = id_exe_bus_o.trap_sret;
    assign is_atomic_exe     = id_exe_bus_o.is_atomic;
    assign is_mul_exe        = id_exe_bus_o.is_mul;
    assign is_div_exe        = id_exe_bus_o.is_div;
    assign ecall_exe         = id_exe_bus_o.ecall;
    assign illegal_inst_exe  = id_exe_bus_o.illegal_inst; 
    assign inst_valid_exe    = id_exe_bus_o.inst_valid;
    assign ebreak_inst_exe   = id_exe_bus_o.ebreak_inst;
    assign is_montgomery_exe = id_exe_bus_o.is_montgomery;
    assign is_word_exe       = id_exe_bus_o.is_word;
    logic is_sfencevma_exe;
    assign is_sfencevma_exe  = id_exe_bus_o.is_sfencevma;
    logic is_fencei_exe;
    assign is_fencei_exe     = id_exe_bus_o.is_fencei;
    assign inst_exe          = id_exe_bus_o.inst;
    assign rob_id_exe        = id_exe_bus_o.rob_id;



    // ============================================
    //                Execute Stage 
    // ============================================


    // forwarding multiplexers (now 64 bits wide!)
    wire [63:0] rdata1_frw_exe, rdata2_frw_exe;

    // // logic added to handle core case in the forwarding 
    // logic [31:0] rdata1_frw_exe_tmp, rdata2_frw_exe_tmp;
    // logic [31:0] rdata1_frw_exe_tmp_ff, rdata2_frw_exe_tmp_ff;
    // logic        exe_mem_reg_en_ff;
    // logic        exe_mem_reg_en_drop;
    // logic        exe_mem_reg_en_rise;
    // always_ff @(posedge clk, negedge reset_n) begin 
    //     if(~reset_n) exe_mem_reg_en_ff <= 'b0;
    //     else exe_mem_reg_en_ff <= exe_mem_reg_en;
    // end
    // assign exe_mem_reg_en_drop =  exe_mem_reg_en_ff & ~exe_mem_reg_en;
    // assign exe_mem_reg_en_rise = ~exe_mem_reg_en_ff &  exe_mem_reg_en;

    // always_ff @(posedge clk, negedge reset_n) begin 
    //     if(~reset_n) begin 
    //         rdata1_frw_exe_tmp_ff <= 'b0;
    //         rdata2_frw_exe_tmp_ff <= 'b0;
    //     end
    //     else if(exe_mem_reg_en_drop) begin 
    //         rdata1_frw_exe_tmp_ff <= rdata1_frw_exe_tmp;
    //         rdata2_frw_exe_tmp_ff <= rdata2_frw_exe_tmp;
    //     end
    // end
    // assign rdata1_frw_exe = (exe_mem_reg_en_rise & ~|forward_rd1_exe) ? rdata1_frw_exe_tmp_ff : rdata1_frw_exe_tmp;
    // assign rdata2_frw_exe = (exe_mem_reg_en_rise & ~|forward_rd2_exe) ? rdata2_frw_exe_tmp_ff : rdata2_frw_exe_tmp;


    // Forwarding now happens at DECODE stage, so EXE stage just uses the forwarded values
    // Data has already been forwarded at ID stage through reg_rdata1_id and reg_rdata2_id
`ifdef STADDR_POISON
    // Inject ONLY on the store path (stp_now is gated by mem_write_exe), so a 70/70 failure
    // cannot come from collateral damage to unrelated ALU operands.
    assign rdata1_frw_exe = stp_now ? (reg_rdata1_exe + 64'h290) : reg_rdata1_exe;
`else
    assign rdata1_frw_exe = reg_rdata1_exe;
`endif
    assign rdata2_frw_exe = reg_rdata2_exe;


    // jalr multiplexer
    logic jalr_exe;
    assign jalr_exe = ~jal_exe & jump_exe;
    logic [63:0] jump_base_pc_exe;              // go to 64 bits
    logic [64:0] pc_jump_exe_temp;              // go to 65 bits (why 65? previously was 33 bits)
    
    // Adjusted for 64 bits!
    mux2x1 #(
        .n(64)
    ) jalr_pc_mux (
        .sel(jalr_exe),             // jalr means jump to ([rs1] + imm)
        .in0(current_pc_exe[63:0]),       // all other (pc + imm)
        .in1(rdata1_frw_exe[63:0]),
        .out_(jump_base_pc_exe[63:0])
    );
    assign pc_jump_exe_temp = jump_base_pc_exe + imm_exe;
    assign pc_jump_exe      = {pc_jump_exe_temp[63:1], 1'b0};



    // multiplxers at alu inputs (exe stage) [now 64 bits wide!]
    logic [63:0] alu_op1_exe;
    logic [63:0] alu_op2_exe;
    mux2x1 #(
        .n(64)
    ) alu_op1_mux (
        .sel(auipc_exe),
        .in0(rdata1_frw_exe),
        .in1(current_pc_exe),
        .out_(alu_op1_exe)       
    );

    // (exe stage)  [now 64 bits wide!]
    mux2x1 #(
        .n(64)
    ) alu_op2_mux (
        .sel(alu_src_exe),
        .in0(rdata2_frw_exe),
        .in1(imm_exe),
        .out_(alu_op2_exe)       
    );


    // ============================================
    //                     ALU
    // ============================================
    alu alu_inst (
        .alu_ctrl(alu_t'(alu_ctrl_exe)),
        .op1(alu_op1_exe),
        .op2(alu_op2_exe),
        .is_word(is_word_exe),
        .alu_result(alu_result_exe), 
        .zero(zero_exe)
    );


// `ifdef pqc
//     logic [31:0] pqc_result_exe;
//     pqc_top pqc_top_inst (
//         .operand1_i    (rdata1_frw_exe),          
//         .operand2_i    (rdata2_frw_exe),         
//         .inst_28_27_26 (fun7_exe[3:1]),          // bits [28:26] of your decoded instruction
//         .result_o      (pqc_result_exe)          
//     );
// `endif

`ifdef crypto
    // ============================================
    //                 Crypto Unit 
    // ============================================

    // additional logic has been added for crypto_unit 
    // add an additional mux here to seelct between aes and sha 

    logic [63:0] crypto_alu_result_exe;
   // assign crypto_result_exe = {32d'0 , crypto_result_exe};

    logic crypto_valid;
    // didnt make any changes here for the moment
    crypto_unit crypto_unit_inst(
                .rs1(rdata1_frw_exe),
                .rs2(rdata2_frw_exe),
                .sha_sel(sha_sel_exe[1:0]),
                .crypto_result(crypto_result_exe),
                .crypto_ctrl(alu_t'(alu_ctrl_exe)),
                .result_valid(crypto_valid)
                );
    
    mux2x1 #(
        .n(64)
    ) crypto_alu_mux (
        .sel(crypto_valid),
        .in0(alu_result_exe),
        .in1(crypto_result_exe),
        .out_(crypto_alu_result_exe)
    );

// didnt make any changes here for the moment
    `ifdef pqc

        logic [63:0] pqc_result_mem;
        logic [63:0] pqc_result_wb;
        pqc_top pqc_top_inst (
            .clk, 
            .reset_n,
            .en(exe_mem_reg_en),
            .operand1_i    (rdata1_frw_exe[63:0]),          
            .operand2_i    (rdata2_frw_exe[63:0]),         
            .inst_28_27_26 (fun7_exe[3:1]),          // bits [28:26] of your decoded instruction
            .result_o      (pqc_result_mem)          
        );

        // assign result_exe = is_montgomery_exe ? pqc_result_exe: crypto_alu_result_exe;
        assign result_exe = crypto_alu_result_exe;
    `else 
        assign result_exe = crypto_alu_result_exe;
    `endif
`else
    `ifdef pqc
        // assign result_exe = is_montgomery_exe ? pqc_result_exe: alu_result_exe;
        assign result_exe = alu_result_exe;
    `else
        assign result_exe = alu_result_exe;
    `endif
`endif




    // ============================================
    //               Two Stage Multiplier
    // ============================================
    mul_unit #(64, ROB_DEPTH) mul_inst (
        .clk(clk),
        .reset_n(reset_n),
        .valid_i(is_mul_exe & ~exe_mem_reg_clr & exe_mem_reg_en),
        .is_word_i(is_word_exe),
        .stall_i(1'b0),  // No stall needed - mul writes directly to ROB
        .funct3_i(fun3_exe),
        .rd_i(rd_exe & {5{is_mul_exe & ~exe_mem_reg_clr & exe_mem_reg_en}}), 
        .rob_id_i(rob_id_exe),
        .rs1_i(rdata1_frw_exe),
        .rs2_i(rdata2_frw_exe),
        .rd_ff  (mul_rd_stage2),
        .rd_ff1 (mul_rd_stage3),
        .rd_ff2 (mul_rd_stage4),
        .rd_o   (mul_rd),
        .rob_id_o(mul_rob_id),
        .busy_o(mul_busy),
        .result_o(mul_result_mem),
        .valid_o (mul_ready)
    );   

    // ============================================
    //   Multicycle Division (out_ of the Pipeline)
    // ============================================
    logic flush_div_;

    // assign flush_div_ = trap | core_halted | flush_div;
    assign flush_div_ = trap | core_halted; // TODO: as of now not flushing on WAW
    div_unit #(64, ROB_DEPTH) div_unit (
        .clk(clk),
        .reset_n(reset_n),
        .flush_i(flush_div_),
        .start_i(is_div_exe & ~exe_mem_reg_clr & exe_mem_reg_en),
        .funct3_i(fun3_exe),
        .rs1_i(rdata1_frw_exe),
        .rs2_i(rdata2_frw_exe),
        .is_word_i(is_word_exe),
        .rd_i(rd_exe),
        .ready_o(div_ready),
        .busy_o(div_busy),
`ifdef tracer 
        .pc_i(current_pc_exe),
        .inst_i(inst_exe),
        .pc_o(div_pc),
        .inst_o(div_inst),
`endif
        .rob_id_i(rob_id_exe),
        .rob_id_o(div_rob_id),
        .rd_o(div_rd),
        .result_o(div_result)
    );


    //////////////////////////////////////////////////////////////////
    //                          HPTW                                //
    //////////////////////////////////////////////////////////////////
    

    bit hptw_stall;       // Stalls pipeline during page walk
`ifdef DPRECHECK_FIX
    wire  dmmu_serve_mem;
    wire  lsu_txn_busy;
    wire  dprecheck_hold;
    wire  dprecheck_st_pending;
    wire  lpf_mem_eff, spf_mem_eff;
    logic precheck_done_q, precheck_clean_q, precheck_lpf_q, precheck_spf_q, precheck_fault_q;
`ifdef DPRECHECK_AF_LATCH
    logic precheck_laf_q, precheck_saf_q;
`endif
`ifdef ATOMIC_MISALIGN_AF
    logic atomic_malign_mem;   // forward decl (ATOMIC_MISALIGN_AF; driven below)
`endif
`ifdef WFI_WAIT
    // WFI_WAIT (2026-09-14): WFI must actually wait. It was a no-op, so an interrupt armed just
    // before WFI (ACT InterruptsSm-00 cp_wfi_mie_1_tw_*: mtimecmp = mtime+100; wfi) was never
    // taken — the test disabled the timer again before it fired. Hold MEM on a valid WFI until a
    // locally enabled interrupt is pending (mie & mip); WFI then commits and a globally enabled
    // interrupt is taken at that commit boundary with epc = wfi+4 (EPC_INT_NEXT), as in Sail.
    logic wfi_wake;
    logic wfi_dec_illegal_mem;   // = exe_mem_bus_o.illegal_inst (assigned with the MEM-stage decodes)
    // Use the registered decode-illegal bit, NOT illegal_inst_mem: the latter includes csr_file's
    // illegal_decode (fed by csr_en <- mem_wb_reg_en), which closed a combinational loop
    // csr_en -> illegal_decode -> wfi_wait_stall -> atomic_unit_stall -> take_interrupt -> trap
    // -> LSU flush -> lsu_stall -> mem_wb_reg_en -> csr_en (Vivado DRC LUTLP-1, 2026-09-15 build).
    // WFI is never a CSR instruction, so csr_illegal_access cannot apply to it; the U-mode WFI
    // illegal term (WFI_U_ILLEGAL) is decoded in ID and is part of exe_mem_bus_o.illegal_inst.
    wire  wfi_wait_stall = inst_valid_mem & (inst_mem == 32'h10500073) & ~wfi_dec_illegal_mem
                         & ~wfi_wake & ~core_halted;
`endif
`ifdef STORE_FAULT_CANCEL
    logic store_fault_cancel_mem;   // forward decl (STORE_FAULT_CANCEL; driven at the DPRECHECK block)
`endif
`ifdef PTW_AF_ACCESS_TYPE
    logic dmmu_laf_cls, dmmu_saf_cls;   // forward decl (PTW_AF_ACCESS_TYPE; driven at the DPRECHECK block)
`endif
`endif
    // (declaration moved to the forward-declaration block near the top — VCS needs it before first use)
    bit hptw_flush;       // internal flush signal (optional depending on LSU)
    // RAW HPTW outputs (registered when sel_hptw=0 because of LSU→HPTW pipeline cut).
    // Use the BYPASSED versions (`hptw_muxed_addr` / `hptw_muxed_rw`) elsewhere —
    // those keep DMMU/cache zero-latency when sel_hptw=0.
    bit [65:0] hptw_muxed_addr_raw;
    bit [1 : 0] hptw_muxed_rw_raw;
    bit core_mem_read;
    bit core_mem_write;
    bit dcache_ack_o;

    // Capture mem_addr_mem_virt at the start of each DTLB walk so the HPTW
    // sees a stable virtual address throughout the multi-cycle page-table walk.
    // mem_addr_mem_virt is a live combinational LSU queue output that can change
    // (e.g. due to store-forwarding dequeuing the head entry) in the same cycle
    // that DTLBMissOrUpdateDAM fires.
    logic [63:0] hptw_vaddr_stable;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            hptw_vaddr_stable <= '0;
`ifdef DPRECHECK_FIX
        else if (DTLBMissOrUpdateDAM && !sel_hptw)
            hptw_vaddr_stable <= dmmu_serve_mem ? mem_addr : mem_addr_mem_virt;
`else
        else if (DTLBMissOrUpdateDAM && !sel_hptw)
            hptw_vaddr_stable <= mem_addr_mem_virt;
`endif
    end

    // SILICON ITLB-GARBAGE FIX (2026-06-14): mirror hptw_vaddr_stable on the
    // I-side. The instruction-side HPTW walk was fed PCSpillF = corrected_pc_if1
    // LIVE (combinational fetch PC). When the front-end redirects mid-walk
    // (e.g. an in-program `sfence.vma` re-fetch, or the 16-bit-spill PC
    // increment), corrected_pc_if1 changes WHILE the I-walk is in flight. The
    // walker's HPTWReadAdr uses TranslationVAdr (= PCSpillF) combinationally at
    // each level (hptw.sv:153/258-267), so a mid-walk VA change makes the next
    // level read the wrong page-table slot, captures PTE=0, short-circuits
    // L1_ADR->LEAF on ~ValidNonLeafPTE (hptw.sv:304-305), and installs a
    // GARBAGE I-TLB entry with PPN=0 (ITLBWriteF, hptw.sv:234). The next fetch
    // then HITS that bogus entry and wanders. The D-side never saw this because
    // it already latches a stable VA (hptw_vaddr_stable, above). Fix: latch the
    // fetch VA at I-walk start and feed the HPTW a STABLE PCSpillF for the whole
    // walk, exactly like the D-side. A real redirect simply re-fetches and
    // re-walks for the new PC; the in-flight walk finishes consistently for the
    // VA it started on and never produces a zero-PTE leaf.
`ifndef IFAULT_DELIVER_FIX
    logic [63:0] iptw_vaddr_stable;
`endif
    // (moved 2026-09-09: declares hptw_imiss_in used by the always_ff below; VCS needs
    //  the declaration to precede the use.)
`ifdef SPURIOUS_IWALK_INJECT
    logic [58:0] inj_blk_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) inj_blk_q <= '0; else inj_blk_q <= current_pc_if1[63:5];
    wire inj_iwalk = (inj_blk_q != current_pc_if1[63:5]) & ~sel_hptw & (SATP_REGW[63:60] != 4'd0) & (immu_priv_eff != 2'b11);
    wire hptw_imiss_in = ITLBMissOrUpdateAF | inj_iwalk;
    // SPURIOUS_IWALK_ABORT: silicon walks were mostly aborted before their PTE reads (7k reads / 27k
    // starts) -> reset the walker 2 cycles after an injected start so sel_hptw only pulses (lend/unlend edges).
`ifdef SPURIOUS_IWALK_ABORT
    logic inj_d1_q, inj_d2_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin inj_d1_q <= 1'b0; inj_d2_q <= 1'b0; end else begin inj_d1_q <= inj_iwalk; inj_d2_q <= inj_d1_q; end
    wire inj_abort = inj_d2_q;
`else
    wire inj_abort = 1'b0;
`endif
`elsif ITLB_MISS_SETTLE
    // ITLB_MISS_SETTLE (2026-09-07, fix13a): the fix12c silicon ring showed the walker starting on every
    // 32-byte fetch block with no I-TLB write => a transient (glitch) I-TLB miss per fetch-address
    // transition launches spurious walks that lend the D$ port continuously. Require the I-side miss
    // to persist for 2 consecutive cycles before the walker may start (a real miss persists until the
    // walk begins; a settling-glitch miss does not). Zero cost on the D side; +1 cycle on real I-walks.
    logic imiss_d1_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) imiss_d1_q <= 1'b0; else imiss_d1_q <= ITLBMissOrUpdateAF;
    wire inj_abort = 1'b0;
    wire hptw_imiss_in = ITLBMissOrUpdateAF & imiss_d1_q;
`else
    wire inj_abort = 1'b0;
    wire hptw_imiss_in = ITLBMissOrUpdateAF;
`endif

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            iptw_vaddr_stable <= '0;
        // Latch on the cycle an I-side walk is about to begin: ITLB miss/AF
        // pending, no concurrent D-side walk request, and the walker is idle
        // (sel_hptw low). D-side requests take priority in the walker, so only
        // latch when this will actually be an I-walk.
        else if (hptw_imiss_in && !DTLBMissOrUpdateDAM && !sel_hptw)
            iptw_vaddr_stable <= corrected_pc_if1;
    end
    // Feed the HPTW a stable fetch VA while it is walking (sel_hptw=1); when
    // idle, pass the live PC so the walk-start latch captures the correct VA
    // and so TLB-hit fetches see zero added latency.
    // VCS-XZ-FIX (2026-06-23): plain continuous assign — net is forward-declared
    // above (near corrected_pc_if1). Continuous assignments are order-independent,
    // so forward references to sel_hptw / iptw_vaddr_stable are fine; only the NET
    // DECLARATION had to precede the first use at the I-MMU instantiation.
`ifdef IMMU_MMODE_LIVE_PC
    // IMMU_MMODE_LIVE_PC (2026-09-14): only an I-side walk needs the walker's latched VA, and
    // the I-MMU translates nothing when its effective privilege is M, so no I-walk can be in
    // progress then. A D-walk started by an MPRV data access in M-mode left iptw_vaddr_stable=0
    // on the IMMU: current_pc_if = PA 0, the I$ fetched PA 0, got an AXI error, held it and
    // reported it on the next real fetch -> phantom instruction access fault on M-mode code
    // (ACT sv39_exceptions_mprv_U_Mmode: mepc=mtval=0x800002dc right after an MPRV store;
    // probe: afraw=1 from icache_fetch_err_i with iaf=hiaf=0). Give the IMMU the live PC then.
    assign hptw_pcspill = (sel_hptw && immu_priv_eff != 2'b11) ? iptw_vaddr_stable : corrected_pc_if1;
`else
    assign hptw_pcspill = sel_hptw ? iptw_vaddr_stable : corrected_pc_if1;
`endif

    // SPURIOUS_IWALK_INJECT (2026-09-07, RED-GATE ONLY — never ship): the fix12c silicon ring showed the
    // walker starting on EVERY 32-byte fetch block with no I-TLB write (transient I-TLB miss per fetch
    // address transition). Reproduce that density in sim: pulse an I-side walker start whenever the
    // IF1 fetch block changes while translation is on and the walker is idle.



    // Constructing AtomicM for Wally compatibility
    bit [1:0] AtomicM;
    bit is_lr_sc; // True if instruction is LR or SC

    // Helper: Check funct5 to distinguish LR/SC from standard AMOs
    // AMO_LR = 5'b00010, AMO_SC = 5'b00011
    assign is_lr_sc = (fun5_mem == 5'b00010) | (fun5_mem == 5'b00011);

    always_comb begin
        if (!is_atomic_mem) begin
            AtomicM = 2'b00; // Standard Load/Store
        end else if (is_lr_sc) begin
            AtomicM = 2'b01; // Load-Reserved / Store-Conditional
        end else begin
            AtomicM = 2'b10; // Standard Atomic (Swap, Add, etc.)
        end
    end

    wire [63 : 0] dcache_rdata_raw;     // Raw read data from D-cache
    wire [63 : 0] mem_rdata_mem_cache;  // Muxed read data (cache or uncached)
`ifdef DIAG_CONSUME
    // DIAG_CONSUME (2026-06-19): STAGE-1 tap = data_r (L2 way+word mux out, cyc T),
    // brought up combinational from the L2 core for cycle-aligned consume-path capture.
    wire [63 : 0] dbg_c_data_r_w;
`endif

    // ============================================
    // LSU → HPTW Pipeline Cut (50 MHz timing closure)
    // ============================================
    // Critical path goes from `load_unit/ld_q.addr` through store-to-load
    // forwarding compare, lsu_controller stall logic, into HPTW's PTE/Walker
    // D-input cones, through DMMU/TLB CAM/RAM, atomic_unit_stall, pipeline
    // reg enables, and lands on `rob_entries[i].pc.CE` (wrong-path-flush enable).
    // The path is ~47 LUTs (38.2 ns at 50 MHz; 84% routing).
    //
    // Cut strategy: register the LSU outputs feeding HPTW's internal state
    // machine + PTE/Walker D-input cones so those cones see stable register
    // outputs. To keep the common case (sel_hptw=0, HPTW idle) zero-cycle-
    // latency, bypass the HPTW's rwmux/lsupadrmux passthrough externally —
    // DMMU/cache see the unregistered LSU outputs when sel_hptw=0. When
    // sel_hptw=1 (HPTW walking), DMMU uses HPTW's outputs as before. Net:
    //   • TLB-hit load/store: zero cycles added (DMMU + cache combinational).
    //   • TLB-miss walk: +1 cycle setup latency (small vs walk's many cycles).
    //   • Trap/redirect path: unchanged.
    //
    // SIGNALS REGISTERED: only MemRWM and the LSU-driven half of IEUAdrExtM.
    // These are the signals that travel through the deep st_fwd_hit/lsu_ctl
    // → HPTW combinational cone. Other HPTW inputs (DTLBMissOrUpdateDAM,
    // AtomicM, Funct3M, etc.) come from already-registered upstream sources
    // (DMMU TLB-miss flop, EXE/MEM pipeline register) so re-registering them
    // doesn't help timing and registering DTLBMissOrUpdateDAM would break
    // pipeline-stall propagation on the cycle the miss is detected.
    // ============================================
    bit core_mem_read_q, core_mem_write_q;
    bit [63:0] mem_addr_mem_virt_q;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            core_mem_read_q     <= 1'b0;
            core_mem_write_q    <= 1'b0;
            mem_addr_mem_virt_q <= 64'd0;
        end else begin
            core_mem_read_q     <= core_mem_read;
            core_mem_write_q    <= core_mem_write;
            mem_addr_mem_virt_q <= mem_addr_mem_virt;
        end
    end

    // Declared early (forward reference resolved). Driven below.
    logic hptw_bus_stall_input;

    // HPTW_NOCUT (2026-06-27, dentry/VIPT-wedge repro): remove the Plan-A LSU->HPTW
    // pipeline cut (the 2026-05-11 FPGA-timing registration of MemRWM/IEUAdrExtM, the
    // ONLY LSU-era timing element on the HPTW walk-START path). The screenshot config
    // (bfd7bd9, no-LSU, already VIPT) had NO such cut: the HPTW saw the LIVE
    // core_mem_read/write/mem_addr_mem_virt. Removing the cut restores that no-LSU
    // walk-start timing so the VIPT cache-core SelHPTW 0->1 index residual (the
    // accept=1/ack=0 + data->0 wedge) is unmasked. ifdef-gated, OFF by default
    // (macro-off == current Plan-A-cut behaviour, byte-identical). Isolated, reversible.
`ifdef HPTW_NOCUT
    wire [1:0]  hptw_memrw_in  = {core_mem_read,   core_mem_write};
    wire [63:0] hptw_idle_addr = mem_addr_mem_virt;
`else
    wire [1:0]  hptw_memrw_in  = {core_mem_read_q, core_mem_write_q};
    wire [63:0] hptw_idle_addr = mem_addr_mem_virt_q;
`endif

`ifdef DPRECHECK_FIX
`ifdef ATOMIC_ACCESS_TYPE
 `define DMMU_WR_REQ dmmu_wr_req_mem
`else
 `define DMMU_WR_REQ mem_write_req_mem
`endif
`ifdef PTW_AF_ACCESS_TYPE
 `define DMMU_LAF dmmu_laf_cls
 `define DMMU_SAF dmmu_saf_cls
`else
 `define DMMU_LAF LSULoadAccessFaultM
 `define DMMU_SAF LSUStoreAmoAccessFaultM
`endif
`ifdef ATOMIC_ACCESS_TYPE
    // ATOMIC_ACCESS_TYPE (2026-09-14): access TYPE for the MEM-stage pre-check of LR/SC/AMO.
    // mem_write_req_mem is not set for atomics, so SC and AMO were translated/checked as
    // READS: a faulting SC/AMO reported a LOAD access/page fault and did not need W. Priv spec
    // 20260120 §3.1.15: LR raises load exceptions; SC and AMO raise store/AMO exceptions.
    // (ACT sv39_exceptions_Zalrsc_Smode: sc @VA 0x140000000 -> cause 5, Sail 7.)
    wire dmmu_wr_req_mem = mem_write_req_mem | (is_atomic_mem & (fun5_mem != 5'b00010));
    hptw #(P) hptw(.clk, .reset(~reset_n), .MemRWM(dmmu_serve_mem ? {mem_to_reg_req_mem, dmmu_wr_req_mem} : hptw_memrw_in), .AtomicM(AtomicM), .ITLBMissOrUpdateAF(hptw_imiss_in), .ITLBWriteF(ITLBWriteF),
`else
    hptw #(P) hptw(.clk, .reset(~reset_n), .MemRWM(dmmu_serve_mem ? {mem_to_reg_req_mem, mem_write_req_mem} : hptw_memrw_in), .AtomicM(AtomicM), .ITLBMissOrUpdateAF(hptw_imiss_in), .ITLBWriteF(ITLBWriteF),
`endif
`else
    hptw #(P) hptw(.clk, .reset(~reset_n), .MemRWM(hptw_memrw_in), .AtomicM(AtomicM), .ITLBMissOrUpdateAF(hptw_imiss_in), .ITLBWriteF(ITLBWriteF),
`endif
      .DTLBMissOrUpdateDAM(DTLBMissOrUpdateDAM), .DTLBWriteM(DTLBWriteM),
      .FlushW(mem_wb_reg_clr | inj_abort), .DCacheBusStallM(hptw_bus_stall_input), .SATP_REGW(SATP_REGW), .PCSpillF({2'b00, hptw_pcspill}),
      .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_ADUE(ENVCFG_ADUE), .PrivilegeModeW(current_priv_mode),
      .ReadDataM(mem_rdata_mem_cache), // ReadDataM is LLEN, but HPTW only needs XLEN
      .WriteDataM(atomic_unit_wdata_intermediate), .Funct3M(mem_op_mem), .LSUFunct3M(), .Funct7M(fun7_mem), .LSUFunct7M(),
`ifdef DPRECHECK_FIX
      .IEUAdrExtM({2'b00, (sel_hptw ? hptw_vaddr_stable : (dmmu_serve_mem ? mem_addr : hptw_idle_addr))}), .PTE(PTE), .IHWriteDataM(mem_wdata_mem), .PageType(PageType), .PreLSURWM(hptw_muxed_rw_raw), .LSUAtomicM(LSUAtomicM),
`else
      .IEUAdrExtM({2'b00, (sel_hptw ? hptw_vaddr_stable : hptw_idle_addr)}), .PTE(PTE), .IHWriteDataM(mem_wdata_mem), .PageType(PageType), .PreLSURWM(hptw_muxed_rw_raw), .LSUAtomicM(LSUAtomicM),
`endif
      .IHAdrM(hptw_muxed_addr_raw), .CMOpM('b0), .LSUCMOpM(), .HPTWStall(hptw_stall), .SelHPTW(sel_hptw),
      .HPTWFlushW(hptw_flush), .LSULoadAccessFaultM(LSULoadAccessFaultM), .LSUStoreAmoAccessFaultM(LSUStoreAmoAccessFaultM),
      .LoadAccessFaultM(), .StoreAmoAccessFaultM(), .HPTWInstrAccessFaultF(hptw_instr_access_fault),
      .LoadPageFaultM(), .StoreAmoPageFaultM(), .LSULoadPageFaultM(LSULoadPageFaultM), .LSUStoreAmoPageFaultM(LSUStoreAmoPageFaultM), .HPTWInstrPageFaultF(hptw_instr_page_fault)
`ifdef HPTWPROBE
      ,.WalkerStateProbe(hptw_walker_state), .PageTypeProbe(hptw_page_type),
       .DTLBWalkProbe(hptw_dtlb_walk), .HPTWRWProbe(hptw_rw_probe)
`endif
    );
`ifdef HPTWPROBE
    wire [3:0] hptw_walker_state;
    wire [1:0] hptw_page_type;
    wire       hptw_dtlb_walk;
    wire [1:0] hptw_rw_probe;
`endif

    // External bypass mux: keep DMMU + downstream consumers at zero-cycle
    // latency when HPTW is idle. HPTW's internal rwmux/lsupadrmux passthrough
    // now lags by 1 cycle (registered MemRWM/IEUAdrExtM inputs) — bypass it.
    wire [1:0]  hptw_muxed_rw   = sel_hptw ? hptw_muxed_rw_raw   : {core_mem_read, core_mem_write};
    wire [65:0] hptw_muxed_addr = sel_hptw ? hptw_muxed_addr_raw : {2'b00, mem_addr_mem_virt};
`ifdef DPRECHECK_FIX
    // The DMMU's TLB LOOKUP address (its .VAdr) is a separate input from the walker's
    // IEUAdrExtM. Overriding only the walker's view made the walker walk the pre-checked VA
    // and write the right DTLB entry while the lookup still used the LSU's (idle = 0) VA ->
    // miss -> walk -> miss forever ([DTLB_WR] key 0x80400 / [DTLB_LK] VAdr=0, u_fetch stuck
    // at its 2nd trip). The D$ keeps hptw_muxed_addr; only the DMMU sees the pre-check VA.
    wire [65:0] dmmu_vaddr = sel_hptw ? hptw_muxed_addr_raw
                           : (dmmu_serve_mem ? {2'b00, mem_addr} : {2'b00, mem_addr_mem_virt});
`endif

    // ILA companion: low 16 bits of the load/store virtual address (the wedge
    // is on `ld s0,8(sp)` at VA ...80008296 — low bits pin the offending access).
    wire [15:0] dbg_mem_va_lo = mem_addr_mem_virt[15:0];

    assign mem_to_reg_mem = hptw_muxed_rw[1];
    assign mem_write_mem = hptw_muxed_rw[0];
    // assign mem_rdata_mem_cache = mem_rdata_mem;
    // assign atomic_unit_wdata_intermediate = mem_wdata_mem_o;
    logic DTLBMissM;

    //////////////////////////////////////////////////////////////////
    //                          DMMU                                //
    //////////////////////////////////////////////////////////////////
    // DCACHE_BYPASS_ALL (2026-07-28, DEBUG-ONLY, Board-2 cache-bypass front): force the
    // D-side cacheability attribute to 0 so EVERY core load/store/AMO to DRAM is routed
    // through the uncached AXI master (sb port -> axi_intercon -> o_ram -> axi_cdc -> MIG),
    // bypassing the L1/L2 dcache 4-tile data-RAM read-out where the physical/analog
    // pointer-load tear lives (repo memory: rootcause-proven-l2-readout-capture-vs-addrmove).
    // The RAW PMA cacheability is preserved on is_dcacheable_pma and still feeds the
    // mmu-internal misalignment/atomic FAULT logic (unchanged). I-cache is UNTOUCHED (its
    // pmachecker .Cacheable() output is unconnected -> icache always caches). HPTW page-table
    // reads still use the dcache (hardwired), but VM/HPTW was ruled out as the crash source.
    // Macro-off => is_dcacheable === is_dcacheable_pma (byte-identical baseline).
    // Revert per TEMPORARY_FPGA_CHANGES.md.
    bit is_dcacheable_pma;
`ifdef DCACHE_BYPASS_ALL
    wire is_dcacheable = 1'b0;
`else
    `UCDBG wire is_dcacheable = is_dcacheable_pma;   // ILA: cached vs uncached routing
`endif
`ifdef UC_SPEC_GUARD
    bit is_didempotent; // AUDIT-FIX MP2: PMA idempotent flag for the MEM-stage PA (0=IO)
`endif

`ifdef UCPDBG
    // UCP4 (2026-06-21): DTLB CAM-internal match state, threaded tlb -> mmu -> here.
    // dbg_dtlb_matches = raw per-entry CAM hit vector (DTLB_ENTRIES=32 wide); the read path
    // (tlbram/tlbmixer) OR-merges these with NO priority encoder, so >1 set bit = H1.
    logic [P.DTLB_ENTRIES-1:0] dbg_dtlb_matches;
    logic [1:0]                dbg_dtlb_hitpagetype;
    // Synthesizable population count of the 32-bit Matches vector, SATURATED at 15. This is
    // THE decisive signal: nmatch>=2 => H1 (multiple CAM lines match the PLIC VA, their
    // PPN/PageType OR-merge to a wrong PA), nmatch==1 => H2 (single hit, wrong PPN -> fill/
    // RAM-read defect). Computed as a balanced adder tree then clamped to 4'hF.
    logic [5:0] dbg_dtlb_popcnt;
    integer     dbg_pc_i;
    always_comb begin
        dbg_dtlb_popcnt = 6'd0;
        for (dbg_pc_i = 0; dbg_pc_i < P.DTLB_ENTRIES; dbg_pc_i = dbg_pc_i + 1)
            dbg_dtlb_popcnt = dbg_dtlb_popcnt + {5'd0, dbg_dtlb_matches[dbg_pc_i]};
    end
    logic [3:0] dbg_tlb_nmatch;
    assign dbg_tlb_nmatch = (dbg_dtlb_popcnt > 6'd15) ? 4'hF : dbg_dtlb_popcnt[3:0];
    logic [1:0] dbg_tlb_hitpagetype;
    assign dbg_tlb_hitpagetype = dbg_dtlb_hitpagetype;

    // ============================================================================
    // UCP5 (2026-06-21): STICKY LATCH of the DTLB CAM multi-match state.
    //
    // WHY: the prior immediate ILA (out_ucp4) caught the M-stage STALL — the
    // resolved PA is held in pipeline regs while the DTLB CAM input is idle, so
    // dbg_dtlb_matches=0 (nmatch=0) at the frozen cycle even though DTLBMiss=0.
    // The CAM `Matches` vector is only valid DURING the lookup cycle. So we LATCH
    // the multi-match state at the lookup and read the latch at the freeze.
    //
    // Trigger: mm_now = (popcnt >= 2) -> 2+ DTLB CAM lines co-match THIS cycle =
    // the H1 multi-match bug signature (normal single-match loads never trip it).
    // On the FIRST mm_now (sticky), latch nmatch / hitpagetype / PA[31:24] and set
    // saw_multimatch=1; hold until reset. The latch records the BAD lookup's
    // match-state regardless of when the freeze is sampled.
    logic       dbg_mm_now;
    assign      dbg_mm_now = (dbg_dtlb_popcnt >= 6'd2);
    (* keep = "true" *) logic       dbg_saw_multimatch;
    (* keep = "true" *) logic [3:0] dbg_lat_nmatch;
    (* keep = "true" *) logic [1:0] dbg_lat_hitpagetype;
    (* keep = "true" *) logic [7:0] dbg_lat_pa_hi;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dbg_saw_multimatch  <= 1'b0;
            dbg_lat_nmatch      <= 4'd0;
            dbg_lat_hitpagetype <= 2'd0;
            dbg_lat_pa_hi       <= 8'd0;
        end else if (dbg_mm_now && !dbg_saw_multimatch) begin
            // FIRST multi-match only (sticky) — capture and hold forever.
            dbg_saw_multimatch  <= 1'b1;
            dbg_lat_nmatch      <= dbg_tlb_nmatch;
            dbg_lat_hitpagetype <= dbg_dtlb_hitpagetype;
            dbg_lat_pa_hi       <= mem_addr_mem[31:24];
        end
    end
`endif

    // ============================================================================
    // MRET_PRIV_DATA_FIX (2026-06-26): D-MMU analog of MRET_PRIV_FETCH_FIX.
    //
    // The D-MMU translate gate (tlbcontrol.sv:67) forces Translate=0 (Bare) when
    // EffectivePrivilegeModeW==M. For data accesses, EffPriv = MPRV ? MPP :
    // PrivilegeModeW (mmu.sv:89). The dmmu instance below drives .PrivilegeModeW
    // with `current_priv_mode` DIRECTLY, which (unlike the I-MMU) is NOT settled
    // across the post-mret M->S window: `current_priv_mode` only updates at the
    // COMMIT-stage mret (commit_trap_mret -> csr_file priv_lvl), >=1 cycle after
    // the MEM-stage mret redirect (trap_mret_mem). A DATA load that reaches the
    // D-MMU translate during that window (MPRV=0) sees stale CurPriv=M ->
    // EffPriv=M -> Translate=0 -> the high kernel VA is sent un-translated to
    // PMA -> truncated PA -> LoadAccessFault (or, if the truncated PA lands in
    // DRAM, a silent wrong/zeroed load = the dentry/whole-pointer-zero corruption).
    //
    // REPRODUCED in functional Verilator (scratchpad/dmmu_repro/dmmu_postmret.S,
    // 2026-06-26): a load of VA 0xffffffff80200000 issued as the first S-mode
    // instruction after `mret` showed Translate=0 / EffPriv=M / satp.MODE=8 /
    // MPP=S / LAF=1 (DMMU_RACE probe), livelocking exactly like the I-MMU case.
    //
    // Fix (mirror of immu_priv_eff): during the settle window present the
    // about-to-commit return privilege (mstatus.MPP, latched as mret_ret_priv_q)
    // to the D-MMU instead of the stale current_priv_mode. MPRV interaction is
    // preserved: mmu.sv still computes EffPriv = MPRV ? MPP : dmmu_priv_eff, so
    // an MPRV-active access is unaffected. The settle machinery
    // (mret_to_translate / mret_priv_settle_q / mret_ret_priv_q) is shared with
    // MRET_PRIV_FETCH_FIX. Off by default => macro-off path byte-identical.
    // ============================================================================
    logic [1:0] dmmu_priv_eff;
`ifdef MRET_PRIV_DATA_FIX
 `ifdef MRET_PRIV_FETCH_FIX
    assign dmmu_priv_eff = mret_to_translate   ? STATUS_MPP      :
                           mret_priv_settle_q  ? mret_ret_priv_q :
                                                 current_priv_mode;
 `else
    // The post-mret settle latch lives under MRET_PRIV_FETCH_FIX; without it
    // there is no settled-priv source, so fall back to the baseline behavior.
    assign dmmu_priv_eff = current_priv_mode;
 `endif
`else
    assign dmmu_priv_eff = current_priv_mode;
`endif

    mmu #(.P(P), .TLB_ENTRIES(P.DTLB_ENTRIES), .IMMU(0))
    dmmu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
      .PrivilegeModeW(dmmu_priv_eff), .DisableTranslation(sel_hptw),
`ifdef DPRECHECK_FIX
      .VAdr(dmmu_vaddr),
`else
      .VAdr(hptw_muxed_addr),
`endif
      .Size(fun3_mem[1 : 0]),
      .PTE(PTE), 
      .PageTypeWriteVal(PageType), 
      .TLBWrite(DTLBWriteM),
      .TLBFlush(TLBFlush),    // FIX restored: 1-cycle pulse
      .PhysicalAddress(mem_addr_mem), 
      .TLBMiss(DTLBMissM), 
`ifdef UC_SPEC_GUARD
      // AUDIT-FIX MP2 (cva6 load_unit.sv:265; cvw pmachecker Idempotent): connect the
      // previously-floating Idempotent output so the UC FSM can refuse to launch a
      // SPECULATIVE read at a non-idempotent (IO/MMIO) region — a wrong-path read of a
      // PLIC claim / W1C status reg has a side effect (it pops the IRQ).
      .Cacheable(is_dcacheable_pma), .Idempotent(is_didempotent), .SelTIM(),
`else
      .Cacheable(is_dcacheable_pma), .Idempotent(), .SelTIM(),
`endif
      .InstrAccessFaultF(), .LoadAccessFaultM(LSULoadAccessFaultM), .StoreAmoAccessFaultM(LSUStoreAmoAccessFaultM), 
      .InstrPageFaultF(), .LoadPageFaultM(LSULoadPageFaultM), .StoreAmoPageFaultM(LSUStoreAmoPageFaultM),
      .LoadMisalignedFaultM(), .StoreAmoMisalignedFaultM(),
      .UpdateDA(DataUpdateDAM), .CMOpM('b0),
`ifdef DPRECHECK_FIX
      .AtomicAccessM(|LSUAtomicM), .ExecuteAccessF(1'b0), .WriteAccessM((dmmu_serve_mem & ~sel_hptw) ? `DMMU_WR_REQ : hptw_muxed_rw[0]), .ReadAccessM((dmmu_serve_mem & ~sel_hptw) ? mem_to_reg_req_mem : hptw_muxed_rw[1]),
`else
      .AtomicAccessM(|LSUAtomicM), .ExecuteAccessF(1'b0), .WriteAccessM(hptw_muxed_rw[0]), .ReadAccessM(hptw_muxed_rw[1]),
`endif
      .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW
`ifdef UCPDBG
      , .dbg_Matches(dbg_dtlb_matches), .dbg_HitPageType(dbg_dtlb_hitpagetype)
`endif
      );

    assign DTLBMissOrUpdateDAM = DTLBMissM | (P.SVADU_SUPPORTED & DataUpdateDAM);

`ifdef MRET_PRIV_WEDGE_DBG
    // OBSERVATIONAL (2026-06-26): why does the post-mret window not commit?
    // Dump the commit/HPTW/stall state every cycle the mret settle window is
    // armed (or the redirect cycle), to locate the wedge mechanism.
    always @(posedge clk) begin
      if (mret_to_translate || mret_priv_settle_q) begin
        $display("WEDGE @t=%0t mtt=%b settle=%b cmtMret=%b curPriv=%b dmmuPriv=%b selHPTW=%b hptwStall=%b ITLBmiss=%b DTLBmiss=%b excMem=%b trap=%b trapMretMem=%b",
                 $time, mret_to_translate, mret_priv_settle_q, commit_trap_mret,
                 current_priv_mode, dmmu_priv_eff, sel_hptw, hptw_stall,
                 ITLBMissF, DTLBMissM, exception_mem, trap, trap_mret_mem);
      end
    end
`endif





    // ============================================
    //           EXE-MEM Pipeline Register
    // ============================================
    
    exe_mem_reg_t exe_mem_bus_i, exe_mem_bus_o;

    assign exe_mem_bus_i = {
    // data signals 
    pc_plus_4_exe,  
    pc_jump_exe,     
    rs2_exe,
    rd_exe, 
    fun3_exe,
    amo_op_exe, // Added
    rdata2_frw_exe,
    imm_exe,
    result_exe,
    rdata1_frw_exe, // send the forwarded rs1 data
    csr_addr_exe,
    current_pc_exe,
    rob_id_exe,
    // control signals
    reg_write_exe,
    mem_write_exe,
    mem_to_reg_exe, 
    branch_exe,
    jump_exe,
    lui_exe,
    zero_exe,
    csr_inst_exe,
    csr_en_exe,
    trap_mret_exe,
    trap_sret_exe,
    is_atomic_exe,
    ecall_exe,
    illegal_inst_exe,
    inst_valid_exe,
    ebreak_inst_exe,
    is_montgomery_exe,
    inst_exe,
    fun7_exe,
    instr_pf_exe,
    instr_af_exe,
    is_sfencevma_exe,
    is_fencei_exe
    `ifdef tracer
        ,rs1_exe
    `endif
    };

    n_bit_reg_wclr #(
        .n($bits(exe_mem_reg_t))
    ) exe_mem_reg (
        .clk(clk),
        .reset_n(reset_n),
        // VCS-XZ-FIX (2026-06-23): was `trap_ret` — a stale name left over from the
        // trap_ret -> trap_ret_mem rename. `trap_ret` is undeclared here, so VCS made
        // it an implicit undriven 1-bit net (x/z) that fed this register clear and the
        // flush_stale_mem reset below. Use the live signal trap_ret_mem (= trap_mret_mem
        // | trap_sret_mem, assigned ~line 840).
`ifdef XRET_STALL_HOLD
        // XRET_STALL_HOLD (2026-09-15): an mret/sret redirecting from MEM while MEM is stalled
        // (mem_wb_reg_en=0) was cleared out of exe_mem before it could move to WB, so it never
        // completed in the ROB: priv never changed and the ROB wedged behind it. Seen on xv6
        // userret: `sret` in MEM while hptw_pipeline_stall=1 (look-ahead fetch fault) -> MEM empty
        // next cycle, wrong-path user code filled the ROB, no commit ever again
        // (sretrepro/sret_u.S reproduces it). Branches already clear only with mem_wb_reg_en;
        // xRETs now do the same (the redirect re-fires while held, like a held branch).
        .clear((exe_mem_reg_clr & mem_wb_reg_en) | trap | (trap_ret_mem & mem_wb_reg_en) | ((is_div_exe | is_mul_exe) & exe_mem_reg_en)),
`else
        .clear((exe_mem_reg_clr & mem_wb_reg_en) | trap | trap_ret_mem | ((is_div_exe | is_mul_exe) & exe_mem_reg_en)),
`endif
        .wen(exe_mem_reg_en),
        .data_i(exe_mem_bus_i),
        .data_o(exe_mem_bus_o)
    );


    // Track flushes that couldn't clear exe_mem due to stall.
    // When flush_rst fires but exe_mem_reg doesn't clear (because mem_wb_reg_en=0
    // from lsu_stall/atomic_unit_stall), the wrong-path instruction survives in
    // the exe_mem register. This flag suppresses its mem_read/mem_write so it
    // doesn't enter the LSU queues as an orphan.
    logic flush_stale_mem;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            flush_stale_mem <= 1'b0;
        else if (trap | trap_ret_mem)   // VCS-XZ-FIX (2026-06-23): was `trap_ret` (stale/undriven)
            flush_stale_mem <= 1'b0;  // trap/trap_ret_mem always clears exe_mem unconditionally
        else if (flush_rst && !mem_wb_reg_en)
            flush_stale_mem <= 1'b1;  // flush fired but exe_mem clear was suppressed
        else if (mem_wb_reg_en)
            flush_stale_mem <= 1'b0;  // pipeline advanced, stale instruction flushed
    end

    logic instr_pf_mem;
    logic instr_af_mem;
    assign instr_pf_mem         = exe_mem_bus_o.final_instr_pf;
    assign instr_af_mem         = exe_mem_bus_o.final_instr_af;

    // data signals 
    assign pc_plus_4_mem   = exe_mem_bus_o.pc_plus_4;  // 64
    assign pc_jump_mem     = exe_mem_bus_o.pc_jump;
    assign rs2_mem         = exe_mem_bus_o.rs2;
    assign fun3_mem        = exe_mem_bus_o.fun3;
    assign amo_op_mem      = exe_mem_bus_o.amo_op; // Added
    assign rdata2_frw_mem  = exe_mem_bus_o.rdata2_frw;
    assign imm_mem         = exe_mem_bus_o.imm;
    assign alu_result_mem  = exe_mem_bus_o.crypto_alu_result;
    assign reg_rdata1_mem  = exe_mem_bus_o.reg_rdata1;
    assign csr_addr_mem    = exe_mem_bus_o.csr_addr;
    assign current_pc_mem_ = exe_mem_bus_o.current_pc;
    assign fun7_mem             = exe_mem_bus_o.fun7;

    // control signals
    assign reg_write_mem_      = exe_mem_bus_o.reg_write;
    assign mem_write_req_mem   = exe_mem_bus_o.mem_write;
    assign mem_to_reg_req_mem  = exe_mem_bus_o.mem_to_reg;
    assign mem_to_reg_pipl_mem = exe_mem_bus_o.mem_to_reg;  // pipelined version for forwarding unit
    assign branch_mem          = exe_mem_bus_o.branch;
    assign jump_mem            = exe_mem_bus_o.jump;
    assign lui_mem             = exe_mem_bus_o.lui; 
    assign zero_mem            = exe_mem_bus_o.zero;
    assign csr_inst_mem        = exe_mem_bus_o.csr_inst;
    assign csr_en_mem          = exe_mem_bus_o.csr_en;
`ifdef SATP_WRITE_REFETCH
    // ⭐ SATP_WRITE_REFETCH (2026-09-05, additive, default-off). A CSR write to satp was NOT a
    // fetch barrier: instructions already fetched at the old translation kept executing.
    // Linux head.S relocate_enable_mmu loads the trampoline satp and RELIES on the very next
    // fetch (VA != PA) faulting into stvec; here it fell through at the physical PC, later
    // parked in .Lsecondary_park (silicon fix4 halt: pc=0x802000cc, stvec=physical park).
    // Gate: silicon_tests/satp_tramp (s5=0xBAD before, s4=1 after). Any CSR op on satp in
    // MEM now flushes younger instructions and refetches pc+4 (the sfence.vma path); the
    // top holds I-fetch 2 cycles so the refetch translates with the committed satp.
    assign satp_wr_mem = csr_en_mem & inst_valid_mem & (csr_addr_mem == 12'h180);
`endif
    assign trap_mret_mem        = exe_mem_bus_o.trap_mret;
    assign trap_sret_mem        = exe_mem_bus_o.trap_sret;
    assign is_atomic_mem       = exe_mem_bus_o.is_atomic;
    assign ecall_mem           = exe_mem_bus_o.ecall;
    assign illegal_inst_mem    = (exe_mem_bus_o.illegal_inst | csr_illegal_access) & inst_valid_mem;
`ifdef WFI_WAIT
    assign wfi_dec_illegal_mem = exe_mem_bus_o.illegal_inst;
`endif
    assign ebreak_inst_mem     = exe_mem_bus_o.ebreak_inst;
    assign is_montgomery_mem   = exe_mem_bus_o.is_montgomery;
    assign rob_id_mem          = exe_mem_bus_o.rob_id;
`ifdef SATP_WRITE_REFETCH
    // The exported sfencevmaM (ROB flush, pipeline-controller IF/ID/EXE clears, redirect,
    // srp reset, store drain) INCLUDES a CSR op on satp: measured in sim, flushing only the
    // ROB left the prefetched younger instructions alive in ID/EXE; their completions landed
    // in the recycled ROB slots of the refetched copies (li a0,68 / jal ra crossed -> ra=0x44
    // -> M-mode fetch fault at 0x44 in sbi_hart_reinit). Only the TLB flush stays pure.
    assign sfencevmaM_pure     = exe_mem_bus_o.is_sfencevma & inst_valid_mem;
    assign sfencevmaM          = sfencevmaM_pure | satp_wr_mem;
`else
    assign sfencevmaM          = exe_mem_bus_o.is_sfencevma & inst_valid_mem;
`endif
    assign fenceiM             = exe_mem_bus_o.is_fencei    & inst_valid_mem;
    // assign inst_mem            = exe_mem_bus_o.inst;
    `ifdef tracer 
    assign rs1_mem             = exe_mem_bus_o.rs1;
    `endif

    // ============================================
    //                Memory Stage 
    // ============================================
    
    // generating memory access signals (write/read) 
    // logic added to handle core case in the forwarding 

    // now 64 bits wide!
    logic [63:0] mem_wdata_frw_mem_tmp;
    logic [63:0] mem_wdata_frw_mem_tmp_ff;

    logic        mem_wb_reg_en_ff;
    logic        mem_wb_reg_en_drop;
    logic        mem_wb_reg_en_rise;
    always_ff @(posedge clk, negedge reset_n) begin 
        if(~reset_n) mem_wb_reg_en_ff <= 'b0;
        else         mem_wb_reg_en_ff <= mem_wb_reg_en;
    end

    assign mem_wb_reg_en_drop =  mem_wb_reg_en_ff & ~mem_wb_reg_en;
    assign mem_wb_reg_en_rise = ~mem_wb_reg_en_ff &  mem_wb_reg_en;

    always_ff @(posedge clk, negedge reset_n) begin 
        if (~reset_n) begin 
            mem_wdata_frw_mem_tmp_ff <= 'b0;        
        end else if(mem_wb_reg_en_drop) begin 
            mem_wdata_frw_mem_tmp_ff <= mem_wdata_frw_mem_tmp;
        end
    end
`ifdef STDATFWFIX
    // ====================================================================
    // STDATFWFIX (2026-06-16) — silicon-physical store-data high-word drop.
    //
    // PINNED SILICON BUG: a `*w` (e.g. addiw) sign-extended ALU result that is
    // EXE->ID forwarded into a BACK-TO-BACK store loses its high 32 bits — the
    // store lands 0x0000_0000_82853af7 instead of 0xffff_ffff_82853af7. With a
    // 4-nop GAP, or with a full `li` (no *w producer), the store is correct.
    //
    // ROOT CAUSE is silicon-physical, NOT an RTL logic hole: Verilator's X3
    // directed repro (stdatfw_x3.S) passes 70/70-clean — the forward mux below
    // already carries the full 64-bit sign-extended value, and alu.sv:47 emits
    // {{32{result_w[31]}}, result_w}. The high word [63:32] is the 32-fanout
    // sign-extension replication of result_w[31]; on the back-to-back forward it
    // travels the long EXE-result -> forward_rd2_id mux -> exe_mem reg ->
    // rdata2_frw_mem -> mem_data_in_mux -> store-aligner combinational chain and
    // does not settle within the cycle on silicon (the low word, which is a
    // direct ALU output, does). A GAP gives the high word an extra cycle to
    // settle (correct); back-to-back does not.
    //
    // FIX: insert a dedicated, placement-stable, dont_touch'd identity buffer on the
    // FULL 64-bit forwarded store data before it feeds the store path. The
    // buffer (a) keeps all 64 bits as one tightly-placed net so [63:32] route
    // together with [31:0] instead of fanning out along the slow sign-extension
    // chain, and (b) dont_touch prevents the synthesizer from re-absorbing the
    // buffer back into that chain. It is a pure identity pass-through, so it is
    // value-EXACT for EVERY operand class (sign-extended *w results AND genuine
    // 64-bit values such as full `li`/forwarded `ld`) and is FUNCTIONALLY INERT
    // in zero-delay simulation (mem_wdata_frw_mem == the unfixed expression every
    // cycle). Only the silicon PLACEMENT/routing of the high bits is stabilized.
    (* keep = "true", dont_touch = "true" *) logic [63:0] mem_wdata_src;
    assign mem_wdata_src = mem_wb_reg_en_rise ? mem_wdata_frw_mem_tmp_ff
                                              : mem_wdata_frw_mem_tmp;
    (* keep = "true", dont_touch = "true" *) logic [63:0] mem_wdata_stable_buf;
    assign mem_wdata_stable_buf = mem_wdata_src;       // identity; dont_touch holds it
    assign mem_wdata_frw_mem    = mem_wdata_stable_buf;
`else
    assign mem_wdata_frw_mem = mem_wb_reg_en_rise ? mem_wdata_frw_mem_tmp_ff : mem_wdata_frw_mem_tmp;
`endif

    // forwarding for mem_write_data
    mux2x1 #(64) mem_data_in_mux (
        .sel(forward_rd2_mem),
        .in0(rdata2_frw_mem),
        .in1(reg_wdata_wb),
        .out_(mem_wdata_frw_mem_tmp)
    );

       
    // assign mem_op_mem = fun3_mem;
    // (declaration moved to the forward-declaration block near the top)
    assign mem_addr = is_atomic_mem ? reg_rdata1_mem : alu_result_mem;
    

    // ============================================
    //              ATOMIC ACCESS LOGIC
    // ============================================

    assign fun5_mem = csr_addr_mem[11:7]; // csr addr is fun12

    // atomic_access_controller aac_inst (
    //     .clk(clk),
    //     .rst(~reset_n),
    //     .is_atomic_mem(is_atomic_mem),
    //     .core_halted(core_halted),
    //     .amo_funct5_mem(fun5_mem),
    //     .amo_funct3_mem(fun3_mem),
    //     .rs2_val_mem(mem_wdata_frw_mem),
    //     .mem_read_req(mem_to_reg_req_mem),
    //     .mem_write_req(mem_write_req_mem),
    //     .mem_addr_req(mem_addr), 
    //     .mem_wdata_req(mem_wdata_frw_mem),
    //     .mem_op_mem(mem_op_mem),
        
    //     .mem_read(mem_to_reg_mem),
    //     .mem_write(mem_write_mem),
    //     .mem_addr(mem_addr_mem),
    //     .mem_wdata(mem_wdata_mem),
    //     .mem_rdata(mem_rdata_mem),
    //     .mem_ack(mem_ack_mem),
    //     .mem_err(mem_err_mem),

    //     .stall_mem(atomic_unit_stall),
    //     .result_rd(atomic_unit_wdata_mem),
    //     .valid_rd(atomic_unit_valid_rd_mem),
    //     .load_addr_malign(load_addr_malign_mem),
    //     .load_access_fault(load_access_fault_mem),
    //     .store_amo_addr_malign(store_amo_addr_malign_mem),
    //     .store_amo_access_fault(store_amo_access_fault_mem)
    // );

    logic lsu_rob_complete_mem;
`ifdef ROB_GEN_TAG
    logic [2:0] lsu_rob_gen, rob_gen_query_val;
`ifdef STQ_GEN_TAG
    logic [2:0] stq_rob_head_gen_w;
`endif
    logic [$clog2(ROB_DEPTH)-1:0] rob_gen_query_id;
`endif
    logic [$clog2(ROB_DEPTH)-1:0] lsu_rob_id_mem;
`ifdef LSUACC
    wire lsu_accept_w;   // ROB ACCEPTED this load completion (guard mirrored, not guessed)
`endif
    logic [$clog2(ROB_DEPTH)-1:0] lsu_st_rob_id_mem;
    logic [$clog2(ROB_DEPTH)-1:0] st_comm_rob_id_o;
    logic [63:0] lsu_rob_data_mem;
`ifdef ROBSTALL_WHY
    logic [6:0]  st_blk_why;
`ifdef STQOUT
    logic        stq_has_entry_w;   // committed_q not empty (the bus-issue qualifier)
    logic [7:0]  stq_bsel_w;        // BYTE SELECT leaving the queue -- 0 => writes nothing
    logic [63:0] stq_addr_w, stq_data_w;
`endif      // which do_enq gate refused the store at the ROB head -> CSR 0x7C1
`endif
`ifdef CT_TRIG_NONCANON
    // ===== NON-CANONICAL FAULT TRIGGER for the commit-trace recorder =====
    // STRATEGIC FIX (2026-08-05): a free-running ring holds the LAST ~1M commits, i.e. mostly
    // irrelevant history -- the corruption happened long before. The recorder supports an
    // external freeze-arm (`trig_ext`) with POST_TRIG_RECORDS=256, so the ring then holds the
    // PRE-trigger run-up: exactly the window containing the corrupting instruction.
    //
    // Trigger on the INVARIANT the corruption violates, not on a location: every observed bad
    // value was a NON-CANONICAL address (sv39 requires addr[63:39] == addr[38]).
    //   0x47826cbe98      -> non-canonical  (measured, load fault at rmqueue_bulk)
    //   0xdead0000_00000122 -> non-canonical (measured, LIST_POISON2 store)
    //   0xffffffff826cbe40 -> canonical (legit kernel)   0x36438 -> canonical (legit user)
    // Location triggers cannot work here: the corruption strikes a different place each boot.
    wire [25:0] ctt_hi   = mem_addr_mem_virt[63:38];
    wire        ctt_noncanon = ~((&ctt_hi) | (~|ctt_hi));
    wire        ctt_fault    = LSULoadPageFaultM | LSUStoreAmoPageFaultM
                             | load_addr_malign_mem | store_amo_addr_malign_mem;
    wire        ct_trig_noncanon = ctt_fault & ctt_noncanon;
`ifdef CT_TRIG_PCMATCH
    // CT_TRIG_PCMATCH (2026-09-07): ALSO freeze-arm the ring when a BAKED PC commits (e.g. the
    // kernel's `die` entry, ffffffff80004270). The fix6 lost store is DETERMINISTIC and its Oops has
    // a CANONICAL bad address (0x20), so the non-canonical trigger never fires and the post-Oops
    // idle loop keeps retiring (no wedge) -- the free-running ring then holds only the last ~1M
    // records before the JTAG halt, ~10 s after the fork. Triggering on `die` freezes the ring
    // with the fork's store history (CT_STPATH) still inside it.
    wire        ct_trig_pc = rob_head_commit && (commit_exception_pc == `CT_TRIG_PC_VAL);
    assign dbg_ct_trig_noncanon = ct_trig_noncanon | ct_trig_pc;
`else
    assign dbg_ct_trig_noncanon = ct_trig_noncanon;
`endif
`endif
`ifdef FAULTWITNESS
    // ===== STORE-PAGE-FAULT vs SFENCE WITNESS (CSR 0x7C6) =====
    // MEASURED on silicon: an INFINITE store-page-fault refault loop (same stval 0x36438, same
    // sepc 0x80c0f860 across 45 s) while the ROB provably never stalls. Hardware A/D update is
    // force-disabled (csr_file.sv ENVCFG_ADUE=0), so the KERNEL must set the dirty bit and then
    // invalidate the TLB. The retry keeps failing, so one of those two steps is not taking effect.
    //
    // This ratio splits the remaining hypothesis space in one reading:
    //   faults >> sfences  => the kernel never reaches the dirty-bit/flush path (software issue)
    //   faults ~= sfences  => the kernel IS flushing and the retry STILL fails => TLB/PTE issue
    logic [15:0] fw_spf_cnt_q;    // store/AMO page faults raised
    logic [15:0] fw_sfence_cnt_q; // sfence.vma executed
    logic        fw_spf_q, fw_sfence_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            fw_spf_cnt_q    <= '0;
            fw_sfence_cnt_q <= '0;
            fw_spf_q        <= 1'b0;
            fw_sfence_q     <= 1'b0;
        end else begin
            fw_spf_q    <= LSUStoreAmoPageFaultM;
            fw_sfence_q <= sfencevmaM;
            // rising edges only, so a multi-cycle MEM-stage hold counts once
            if (LSUStoreAmoPageFaultM & ~fw_spf_q    & (fw_spf_cnt_q    != 16'hffff))
                fw_spf_cnt_q    <= fw_spf_cnt_q + 16'd1;
            if (sfencevmaM         & ~fw_sfence_q & (fw_sfence_cnt_q != 16'hffff))
                fw_sfence_cnt_q <= fw_sfence_cnt_q + 16'd1;
        end
    end
    wire [31:0] fault_witness = {fw_sfence_cnt_q, fw_spf_cnt_q};
`ifdef FAULTWITNESS_TRACE
    always_ff @(posedge clk)
        if (reset_n & ((LSUStoreAmoPageFaultM & ~fw_spf_q) | (sfencevmaM & ~fw_sfence_q)))
            $display("[FAULTW] spf=%0d sfence=%0d (spf_now=%b sfence_now=%b)",
                     fw_spf_cnt_q, fw_sfence_cnt_q, LSUStoreAmoPageFaultM, sfencevmaM);
`endif
`endif
`ifdef ROBSTALL_CLASS
    logic [7:0]  rob_stall_code;   // sticky ROB-head stall diagnosis -> CSR 0x7C0
    logic [63:0] rob_stall_pc;     // PC of the instruction whose completion never came -> 0x7C2
    logic [31:0] rob_stall_info;   // head rd / rob_id / occupancy / flags        -> 0x7C3
    logic [31:0] rob_disc;         // discarded-completion witness              -> 0x7C5
    logic [31:0] rob_stall_lsu_q;  // LSU snapshot latched at arm                 -> 0x7C4
    logic        rob_armed_q;
    // THE DISCRIMINATOR: at the instant the head is declared stuck, is the LSU still WAITING on
    // memory (core_mem_read/write asserted, no ack) -- meaning the cache/AXI/MIG path is hung --
    // or is it IDLE, meaning the completion was genuinely DROPPED? One bit separates
    // "memory subsystem stalled" from "completion lost", which are different defects entirely.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rob_armed_q     <= 1'b0;
            rob_stall_lsu_q <= '0;
        end else begin
            rob_armed_q <= rob_stall_code[7];
            if (rob_stall_code[7] && !rob_armed_q)
                rob_stall_lsu_q <= { 5'b0,
                                     4'b0,                  // [26:23] reserved (HPTW state is
                                                            // behind HPTWPROBE, not in prod)
                                     uc_state_q,            // [22:20] UC/MMIO FSM state
                                     4'b0,
                                     giveup_lsu_suppress,   // [15]
                                     lsu_st_comp_valid,     // [14]
                                     lsu_rob_stall,         // [13]
                                     lsu_rob_complete_mem,  // [12] the load-completion strobe
                                     sel_hptw,              // [11]
                                     dummy_ack,             // [10]
                                     core_mem_write,        // [9]
                                     core_mem_read,         // [8]
                                     3'b0, lsu_rob_id_mem[4:0] };  // [4:0]
            if (rob_stall_code[7] && !rob_armed_q)
                $display("[%0t] ROBSTALL-LSU rd=%b wr=%b ack=%b hptw=%b complete=%b robstall=%b stcomp=%b giveup=%b ld_robid=%0d uc_state=%0d",
                         $time, core_mem_read, core_mem_write, dummy_ack, sel_hptw,
                         lsu_rob_complete_mem, lsu_rob_stall, lsu_st_comp_valid,
                         giveup_lsu_suppress, lsu_rob_id_mem, uc_state_q);
        end
    end
`endif
    logic        lsu_rob_stall;
    logic        lsu_st_comp_valid;
    logic [7:0] st_bsel;
    bit dummy_ack;

    // Forward declarations for uncached AXI FSM signals (defined later in file)
    // uc_ack_q mark_debug'd for the ILA_UNCSTORE ILA (single-cycle UC-complete
    // pulse). TEMPORARY — see TEMPORARY_FPGA_CHANGES.md.
`ifdef ILA_UNCSTORE
    logic uc_ack_q;
`else
    logic        uc_ack_q;
`endif
    `UCDBG logic uncached_stall;              // ILA: is the pipeline actually held?
`ifndef FENCEI_DCACHE_DRAIN
    // FENCEI_DCACHE_DRAIN off: the fence.i drain stall term is a hard 0 so the OR
    // into atomic_unit_stall is a no-op and the path is byte-identical to baseline.
    wire         fencei_drain_stall = 1'b0;
`endif

`ifdef HPTW_STORE_ORDER_FIX
    // HPTW_STORE_ORDER_FIX (Layer 1): enable the SFENCE_DRAIN_FIX plumbing
    // (lsu_store_drained from the LSU store queue) AND add l2_store_settled from
    // the cache, so the sfence.vma stall waits for BOTH the LSU queue empty AND the
    // store actually settled into the L2 data RAM (a true commit barrier).
    wire         lsu_store_drained;
    wire         l2_store_settled;
`elsif SFENCE_DRAIN_FIX
    // SFENCE_DRAIN_FIX (2026-06-17): LSU store-queue-drained indication. High when
    // both the completed_q and committed_q in store_unit are empty (all committed
    // stores have reached the L2 / are globally visible).
    wire         lsu_store_drained;
`endif
`ifdef HPTW_NATIVE_INTACK
    // HPTW_NATIVE_INTACK (2026-06-22): the cache's data-coupled INTERNAL read-hit ack
    // (inport_ack_r), driven out of l2_cache for the skew-immune HPTW own-ack. See the
    // HPTW_NATIVE_INTACK glue below and SILICON_STOREFAULT_REPRO_2026_06_22.md.
    wire         dcache_int_ack_o;
`endif

`ifdef GIVEUP_FAULT_ALLPATHS
    // GIVEUP_FAULT_ALLPATHS (2026-07-18): forward-declared sticky give-up state.
    // Driven in the always_ff near the L2ACK_WDOG block below; referenced here so
    // the LSU-op suppression (mem_read_i/mem_write_i) can hold off a store whose
    // give-up beacon fault is about to trap it. See the full comment block below.
    logic        giveup_fault_q;
    logic [63:0] giveup_addr_q;
    logic        giveup_is_hptw_q;
    wire         giveup_lsu_suppress = giveup_fault_q;
`else
    wire         giveup_lsu_suppress = 1'b0;
`endif
`ifdef FWDWITNESS
    // staged for cycle 31 — which source fed the failing load: a forwarded store or the cache?
    wire        stfw_hit_w;
    wire [7:0]  stfw_bsel_w;
    wire [7:0]  stfw_ldbsel_w;
    wire        stfw_any_w, stfw_all_w;
`endif
    lsu lsu_inst (
`ifdef STORE_FAULT_CANCEL
        .st_cancel_i(store_fault_cancel_mem),
        .st_cancel_rob_id_i(rob_id_mem),
`endif
`ifdef FWDWITNESS
        .st_fwd_hit_o(stfw_hit_w),
        .st_fwd_bsel_o_dbg(stfw_bsel_w),
        .head_ld_bsel_o(stfw_ldbsel_w),
        .fwd_hit_any_o(stfw_any_w),
        .fwd_comp_all_o(stfw_all_w),
`endif
        .clk(clk),
        .reset_n(reset_n),

        .mem_addr_mem_i(mem_addr),
`ifdef STQ_GEN_TAG
        .rob_head_gen_i(stq_rob_head_gen_w),
`endif 
        .mem_wdata_mem_i(mem_wdata_frw_mem),
        .mem_fun3_mem_i(fun3_mem),
        .mem_rd_mem_i(rd_mem),
        // FIX (2026-06-15): also suppress the LSU op on a PAGE fault, not just an
        // access fault. Previously a page-faulting store still posted to the store
        // queue (wrote memory!) and a page-faulting load still issued — and because
        // the store wasn't held at MEM, its exception was reported one instruction
        // late (wrong mepc/mtval). Gating on LSULoad/StoreAmoPageFaultM mirrors the
        // access-fault gating so a faulting access neither performs the memory op
        // nor advances the pipeline before the trap. Verified by exc_fault_matrix.S.
`ifdef DPRECHECK_FIX
`ifdef ATOMIC_MISALIGN_AF
        .mem_read_i(mem_to_reg_req_mem   & ~load_addr_malign_mem & ~store_amo_addr_malign_mem & ~load_access_fault_mem & ~lpf_mem_eff & ~flush_stale_mem & ~giveup_lsu_suppress & ~atomic_malign_mem),
`else
        .mem_read_i(mem_to_reg_req_mem   & ~load_addr_malign_mem & ~store_amo_addr_malign_mem & ~load_access_fault_mem & ~lpf_mem_eff & ~flush_stale_mem & ~giveup_lsu_suppress),
`endif
`else
        .mem_read_i(mem_to_reg_req_mem   & ~load_addr_malign_mem & ~store_amo_addr_malign_mem & ~load_access_fault_mem & ~LSULoadPageFaultM & ~flush_stale_mem & ~giveup_lsu_suppress),
`endif
`ifdef DPRECHECK_FIX
`ifdef ATOMIC_MISALIGN_AF
        .mem_write_i(mem_write_req_mem & ~store_amo_addr_malign_mem & ~store_amo_access_fault_mem & ~spf_mem_eff & ~flush_stale_mem & ~giveup_lsu_suppress & ~atomic_malign_mem),
`else
        .mem_write_i(mem_write_req_mem & ~store_amo_addr_malign_mem & ~store_amo_access_fault_mem & ~spf_mem_eff & ~flush_stale_mem & ~giveup_lsu_suppress),
`endif
`else
        .mem_write_i(mem_write_req_mem & ~store_amo_addr_malign_mem & ~store_amo_access_fault_mem & ~LSUStoreAmoPageFaultM & ~flush_stale_mem & ~giveup_lsu_suppress),
`endif
        .mem_rob_id_mem_i(rob_id_mem),

        // AMO support
        .is_amo_mem_i(is_atomic_mem),
        .amo_op_mem_i(amo_op_mem),
        .rs2_data_mem_i(mem_wdata_frw_mem),

        // interface to memory system 
        .mem_addr_mem_o     (mem_addr_mem_virt),
        .mem_wdata_mem_o    (atomic_unit_wdata_intermediate),
        .mem_fun3_mem_o     (mem_op_mem),
        .mem_read_mem_o     (core_mem_read),
        .mem_write_mem_o    (core_mem_write),
        .mem_wsel_mem_o     (mem_wsel_mem),
        .mem_rdata_mem_i    (mem_rdata_mem_cache),
        .mem_ack_mem_i      ((dummy_ack | uc_ack_q) & ~sel_hptw),     //was changed from .mem_ack_mem_i(mem_ack_mem & ~sel_hptw),
        .mem_err_mem_i      (mem_err_mem),
`ifdef DPRECHECK_FIX
        .lsu_txn_busy_o     (lsu_txn_busy),
`ifdef DPRECHECK_NOHOLD
        .mem_hold_i         (DTLBMissM | sel_hptw | uncached_stall),
`else
        .mem_hold_i         (DTLBMissM | sel_hptw | uncached_stall | dmmu_serve_mem),
`endif
`else
        .mem_hold_i         (DTLBMissM | sel_hptw | uncached_stall),  // Block LSU transaction start during DTLB miss/HPTW walk/uncached txn
`endif

        .lsu_rob_complete_o (lsu_rob_complete_mem),
`ifdef ROB_GEN_TAG
        .rob_gen_query_val_i(rob_gen_query_val),
        .rob_gen_query_id_o (rob_gen_query_id),
        .lsu_rob_gen_o      (lsu_rob_gen),
`endif
        .lsu_comm_rob_id_o  (st_comm_rob_id_o),
        .lsu_rob_id_o       (lsu_rob_id_mem),
        .lsu_st_rob_id_o    (lsu_st_rob_id_mem),
        .lsu_rob_data_o     (lsu_rob_data_mem),

        // AMO ROB interface
        .lsu_amo_set_store_o(lsu_amo_set_store),
        .lsu_amo_rob_id_o   (lsu_amo_rob_id),

        // exceptions signals can be added here TODO:
        .rob_commit_valid_i(commit_store),
        .rob_commit_rob_id_i(commit_rob_id),

        .rob_flush_i(flush_rst | trap),
        .rob_flush_rob_id_i(rob_id_mem),
        .rob_head_i(rob_head),
        .rob_n_i(rob_n),
        .rob_head_is_store_i(rob_head_is_store),
        .lsu_st_direct_valid_o(lsu_st_direct_valid),
        .trap_i(trap),
`ifdef NOPROG_WDOG
        .lsu_stall_o(lsu_stall_raw), // NOPROG_WDOG: gated below before the pipeline controller
`else
        .lsu_stall_o(lsu_stall), // to be sent to the pipeline controller
`endif

        // hazard detection interface 
        .rd_mem_i(exe_mem_bus_o.rd),
        .rs1_id_i(rs1_id),
        .rs2_id_i(rs2_id),
        .load_hazard_o(load_hazard),
        .lsu_rob_stall_o(lsu_rob_stall),
        .lsu_st_comp_valid_o(lsu_st_comp_valid)
`ifdef ROBSTALL_WHY
        ,.why_query_id_i (rob_head)
        ,.st_blk_why_o   (st_blk_why)
`ifdef STQOUT
        ,.dbg_stq_has_entry_o (stq_has_entry_w)
        ,.dbg_stq_bsel_o      (stq_bsel_w)
        ,.dbg_stq_addr_o      (stq_addr_w)
        ,.dbg_stq_data_o      (stq_data_w)
`endif
`ifdef STQTRACE
        ,.stq_pcm_i      (stq_pcm_w)
        ,.stq_info_o     (stq_info_w)
        ,.stq_enq_addr_o (stq_enq_addr_w)
        ,.stq_iss_addr_o (stq_iss_addr_w)
`endif
`endif
`ifdef HPTW_STORE_ORDER_FIX
        , .store_drained_o(lsu_store_drained)
`elsif SFENCE_DRAIN_FIX
        , .store_drained_o(lsu_store_drained)
`endif
`ifdef AMOCAP
        , .dbg_amo_rdata_latched_o(dbg_amo_rdata_latched)
        , .dbg_amo_rdata_settled_o(dbg_amo_rdata_settled)
        , .dbg_amo_compute_en_o(dbg_amo_compute_en)
        , .dbg_amo_compute_en_dly_o(dbg_amo_compute_en_dly)
        , .dbg_amo_load_issue_o(dbg_amo_load_issue)
        , .dbg_amo_store_issue_o(dbg_amo_store_issue)
        , .dbg_amo_unit_done_o(dbg_amo_unit_done)
        , .dbg_amo_wdata_o(dbg_amo_wdata)
        , .dbg_amo_result_o(dbg_amo_result)
        , .dbg_amo_addr_o(dbg_amo_addr)
        , .dbg_amo_op_o(dbg_amo_op)
        , .dbg_amo_funct3_o(dbg_amo_funct3)
        , .dbg_amo_is_word_o(dbg_amo_is_word)
`endif
    );
`ifdef NOPROG_WDOG
    // NOPROG_WDOG: mask lsu_stall when the no-progress watchdog has tripped, so the
    // stalled MEM load/store can reach WB and take the injected access-fault.
    // noprog_release is a forward-referenced net (declared with the watchdog logic
    // below); constant-0 until the watchdog fires, so behaviour is unchanged in
    // normal operation. Macro-off path drives lsu_stall directly (byte-identical).
    logic lsu_stall_raw;
    assign lsu_stall = lsu_stall_raw & ~noprog_release;
`endif
    // Load address misalignment: fires when a load EA is not naturally aligned.
    logic ld_misalign_raw;
    always_comb begin
        case (fun3_mem[1:0])
            2'b01: ld_misalign_raw = mem_addr[0];        // LH/LHU: 2-byte align
            2'b10: ld_misalign_raw = |mem_addr[1:0];     // LW/LWU: 4-byte align
            2'b11: ld_misalign_raw = |mem_addr[2:0];     // LD:      8-byte align
            default: ld_misalign_raw = 1'b0;              // LB/LBU:  always aligned
        endcase
    end
    // Store/AMO address misalignment: same rules, covers stores and AMOs.
    logic st_misalign_raw;
    always_comb begin
        case (fun3_mem[1:0])
            2'b01: st_misalign_raw = mem_addr[0];        // SH: 2-byte align
            2'b10: st_misalign_raw = |mem_addr[1:0];     // SW: 4-byte align
            2'b11: st_misalign_raw = |mem_addr[2:0];     // SD: 8-byte align
            default: st_misalign_raw = 1'b0;              // SB: always aligned
        endcase
    end

    // PMA check at MEM stage using the pipeline-register address (mem_addr).
    // This fires combinationally before the LSU queue is written, so it correctly
    // gates mem_read_i / mem_write_i and raises the exception in-stage.
    logic pma_load_fault_mem, pma_store_amo_fault_mem;
    logic mem_stage_cacheable;
    // hw_014 (2026-06-06): pmachecker keeps the original VA-based check (works in bare
    // mode where VA==PA). For sv39 mode, this checker is suppressed (gated below) and
    // we rely solely on the D-MMU's internal pmachecker via LSU*AccessFaultM.
    pmachecker #(P) mem_stage_pma(
        .PhysicalAddress(mem_addr[P.PA_BITS-1:0]),
        .Size(fun3_mem[1:0]),
        .CMOpM('b0),
        .AtomicAccessM(is_atomic_mem),
        .ExecuteAccessF(1'b0),
`ifdef ATOMIC_ACCESS_TYPE
        // bare-mode PMA check: LR is a load, SC/AMO are store/AMO (was: every atomic a write)
        .WriteAccessM(mem_write_req_mem | (is_atomic_mem & (fun5_mem != 5'b00010))),
        .ReadAccessM((mem_to_reg_req_mem & ~is_atomic_mem) | (is_atomic_mem & (fun5_mem == 5'b00010))),
`else
        .WriteAccessM(mem_write_req_mem | is_atomic_mem),
        .ReadAccessM(mem_to_reg_req_mem & ~is_atomic_mem),
`endif
        .PBMemoryType(2'b00),
        .Cacheable(mem_stage_cacheable),
        .Idempotent(),
        .SelTIM(),
        .PMAInstrAccessFaultF(),
`ifdef PMP_BARE_DATA_CHECK
        .PMALoadAccessFaultM(pma_load_fault_pma),
        .PMAStoreAmoAccessFaultM(pma_store_amo_fault_pma)
    );
    // PMP_BARE_DATA_CHECK (2026-09-14): with satp=Bare the data-side fault is taken from this
    // PMA-only checker (the D-MMU's combined PMA|PMP fault is deliberately ignored in bare
    // mode, hw_014 v7), so S/U-mode data PMP was NEVER enforced without paging: a load or
    // store in a locked/no-R/no-W region simply ran (ACT PMPS_cfg_XWR: `lb` in locked entry 5
    // with R=0 -> Sail load-access-fault, core read 0x67; 0 data PMP traps in the whole run).
    // Add a PMP-only check on the same bare-mode PA / size / access type, at the effective
    // (MPRV-aware) privilege; pmpchecker itself only enforces M-mode on locked entries.
    logic pma_load_fault_pma, pma_store_amo_fault_pma;
    logic pmp_bare_load_fault, pmp_bare_store_fault;
    wire [1:0] pmp_bare_priv = (current_priv_mode == 2'b11 && STATUS_MPRV) ? STATUS_MPP : current_priv_mode;
    pmpchecker #(P) mem_stage_pmp (
        .PhysicalAddress(mem_addr[P.PA_BITS-1:0]),
        .EffectivePrivilegeModeW(pmp_bare_priv),
        .PMPCFG_ARRAY_REGW(PMPCFG_ARRAY_REGW),
        .PMPADDR_ARRAY_REGW(PMPADDR_ARRAY_REGW),
        .ExecuteAccessF(1'b0),
`ifdef ATOMIC_ACCESS_TYPE
        .WriteAccessM(mem_write_req_mem | (is_atomic_mem & (fun5_mem != 5'b00010))),
        .ReadAccessM((mem_to_reg_req_mem & ~is_atomic_mem) | (is_atomic_mem & (fun5_mem == 5'b00010))),
`else
        .WriteAccessM(mem_write_req_mem | is_atomic_mem),
        .ReadAccessM(mem_to_reg_req_mem & ~is_atomic_mem),
`endif
        .Size(fun3_mem[1:0]),
        .CMOpM(4'b0),
        .PMPInstrAccessFaultF(),
        .PMPLoadAccessFaultM(pmp_bare_load_fault),
        .PMPStoreAmoAccessFaultM(pmp_bare_store_fault)
    );
    assign pma_load_fault_mem      = pma_load_fault_pma      | pmp_bare_load_fault;
    assign pma_store_amo_fault_mem = pma_store_amo_fault_pma | pmp_bare_store_fault;
`else
        .PMALoadAccessFaultM(pma_load_fault_mem),
        .PMAStoreAmoAccessFaultM(pma_store_amo_fault_mem)
    );
`endif

    // Zicclsm: when ZICCLSM_SUPPORTED and address is cacheable, misaligned
    // loads/stores are handled in hardware — suppress the fault.
    // Misaligned atomics still fault (they become access faults per spec).
    logic zicclsm_suppress;
    assign zicclsm_suppress = P.ZICCLSM_SUPPORTED & mem_stage_cacheable;

    assign load_addr_malign_mem = mem_to_reg_req_mem & ~is_atomic_mem & ld_misalign_raw
                                  & ~zicclsm_suppress;
`ifdef ATOMIC_MISALIGN_AF
    // ATOMIC_MISALIGN_AF (2026-09-14): a misaligned LR/SC/AMO raises an ACCESS fault, not an
    // address-misaligned exception. Priv spec 20260120 §3.6.4: LR/SC always raise an exception
    // when misaligned, a misaligned AMO without a MAG PMA raises one, and "implementations may
    // raise access-fault exceptions instead of address-misaligned exceptions ... indicating the
    // instruction should not be emulated by a trap handler" (OpenSBI emulates only plain
    // loads/stores). §3.1.15: LR raises LOAD exceptions, SC/AMO raise store/AMO exceptions —
    // the old path reported cause 6 for LR too. Matches the ACT config (sail.json amo/lrsc =
    // AccessFault, LRSC_MISALIGNED_BEHAVIOR "always raise access fault"). Like the misaligned
    // exception it replaces (and Sail, which checks alignment before translation), it outranks
    // the page fault.
    assign atomic_malign_mem  = is_atomic_mem & st_misalign_raw;
    wire atomic_malign_lr_mem = atomic_malign_mem & (fun5_mem == 5'b00010);
    wire atomic_malign_laf    = atomic_malign_lr_mem;
    wire atomic_malign_saf    = atomic_malign_mem & ~atomic_malign_lr_mem;
    assign store_amo_addr_malign_mem = mem_write_req_mem & ~is_atomic_mem & st_misalign_raw
                                       & ~zicclsm_suppress;
`else
    assign store_amo_addr_malign_mem = (mem_write_req_mem | is_atomic_mem) & st_misalign_raw
                                       & ~(zicclsm_suppress & ~is_atomic_mem);
`endif
    // hw_014 v7 (2026-06-07): use mem_stage_pma in BARE mode only, LSU*AccessFaultM in
    // SV39 mode only. Never OR them — the D-MMU's internal pmachecker fires spurious
    // faults on legit MMIO/DRAM stores in bare mode (verified Phase 12 WFI loop on
    // store to UART IER 0x20000004 and DRAM 0x80046e48).
    wire mmu_active_w = (|SATP_REGW[63:60]);
`ifdef L2_GIVEUP_FAULT
    // L2_GIVEUP_FAULT (2026-06-27): the L2 outport lost-beat watchdog, after
    // exhausting its retry budget, FORCES a refill completion with STALE/ZEROED
    // read_data_q + read_error_q=1 (l2_cache_outport.sv:517,522-528; the user's
    // mem_write_failed.png shows mem_rdata settling to 0 at the wedge). That error
    // (inport_error_o = error_q, l2_cache_core_vipt.sv:2434) was DROPPED (port left
    // unconnected, :2950) -> the core consumed the whole-pointer-ZERO silently = the
    // leading dentry corruption candidate. Route it into the architectural load/store
    // ACCESS-FAULT so a give-up (or any real AXI SLVERR/DECERR, also previously
    // dropped) becomes a clean, debuggable oops with a faulting PC instead of silent
    // corruption. Gated to the core's own data access (~sel_hptw; the HPTW PTE-read
    // give-up has its own walk-fault path) and to the completion cycle (dcache_ack_o)
    // so it fires exactly on the corrupt op. Inert in normal operation (give-up never
    // fires without a lost beat) -> macro-off BYTE-IDENTICAL, riscv-dv unchanged.
    // VCS single-pass fwd-decl (moved up from below; net driven by .inport_error_o
    // port connection later — semantics unchanged, VCS-compile-only reorder).
    wire dcache_giveup_error_w;
    wire l2_giveup_err_mem = dcache_giveup_error_w & dcache_ack_o & ~sel_hptw;
`ifdef DPRECHECK_FIX
`ifdef DPRECHECK_AF_LATCH
    assign load_access_fault_mem      = (mmu_active_w ? ((`DMMU_LAF & dmmu_serve_mem) | precheck_laf_q) : pma_load_fault_mem)
`else
    assign load_access_fault_mem      = (mmu_active_w ? (LSULoadAccessFaultM & dmmu_serve_mem)      : pma_load_fault_mem)
`endif
`else
    assign load_access_fault_mem      = (mmu_active_w ? LSULoadAccessFaultM      : pma_load_fault_mem)
`endif
                                        | (l2_giveup_err_mem & mem_to_reg_req_mem)
`ifdef ATOMIC_MISALIGN_AF
                                        | atomic_malign_laf
`endif
                                        ;
`ifdef DPRECHECK_FIX
`ifdef DPRECHECK_AF_LATCH
    assign store_amo_access_fault_mem = (mmu_active_w ? ((`DMMU_SAF & dmmu_serve_mem) | precheck_saf_q) : pma_store_amo_fault_mem)
`else
    assign store_amo_access_fault_mem = (mmu_active_w ? (LSUStoreAmoAccessFaultM & dmmu_serve_mem) : pma_store_amo_fault_mem)
`endif
`else
    assign store_amo_access_fault_mem = (mmu_active_w ? LSUStoreAmoAccessFaultM : pma_store_amo_fault_mem)
`endif
                                        | (l2_giveup_err_mem & (mem_write_req_mem | is_atomic_mem))
`ifdef ATOMIC_MISALIGN_AF
                                        | atomic_malign_saf
`endif
                                        ;
`else
`ifdef DPRECHECK_FIX
`ifdef DPRECHECK_AF_LATCH
    assign load_access_fault_mem      = (mmu_active_w ? ((`DMMU_LAF & dmmu_serve_mem) | precheck_laf_q) : pma_load_fault_mem)
`ifdef ATOMIC_MISALIGN_AF
                                        | atomic_malign_laf
`endif
                                        ;
`else
    assign load_access_fault_mem      = mmu_active_w ? (LSULoadAccessFaultM & dmmu_serve_mem)      : pma_load_fault_mem;
`endif
`else
    assign load_access_fault_mem      = mmu_active_w ? LSULoadAccessFaultM      : pma_load_fault_mem;
`endif
`ifdef DPRECHECK_FIX
`ifdef DPRECHECK_AF_LATCH
    assign store_amo_access_fault_mem = (mmu_active_w ? ((`DMMU_SAF & dmmu_serve_mem) | precheck_saf_q) : pma_store_amo_fault_mem)
`ifdef ATOMIC_MISALIGN_AF
                                        | atomic_malign_saf
`endif
                                        ;
`else
    assign store_amo_access_fault_mem = mmu_active_w ? (LSUStoreAmoAccessFaultM & dmmu_serve_mem) : pma_store_amo_fault_mem;
`endif
`else
    assign store_amo_access_fault_mem = mmu_active_w ? LSUStoreAmoAccessFaultM : pma_store_amo_fault_mem;
`endif
`endif
    // assign atomic_unit_stall = 1'b0;


    assign mem_write_mem_o = mem_write_mem; // connect with lsu
    assign mem_addr_mem_o  = mem_addr_mem;   // connect with lsu
    // assign mem_wdata_mem_o = mem_wdata_mem;  // connect with lsu
    assign mem_op_mem_o    = mem_op_mem;     // connect with lsu


    // ========================================================================
    // 1. D-CACHE MODE LOGIC
    // ========================================================================
    logic paging_enabled;
    // P.XLEN is available from import cvw::*;
    assign paging_enabled = (P.XLEN == 32) ? SATP_REGW[31] : (|SATP_REGW[63:60]);

    // Effective Privilege for Data (Handling MPRV)
    logic [1:0] effective_priv;
    assign effective_priv = (current_priv_mode == 2'b11 && STATUS_MPRV) ? STATUS_MPP : current_priv_mode;

`ifdef DPRECHECK_FIX
    wire  memop_in_mem = inst_valid_mem & (mem_to_reg_req_mem | mem_write_req_mem)
                       & mmu_active_w & (effective_priv != 2'b11);
    // Privilege-settle guard (mirrors the proven I-side `ifault_settle`): for a few cycles
    // around a trap / trap return the DMMU still checks with the OLD privilege, so a U-page
    // access seen "from S" raises a transient, meaningless permission fault. Sampling it here
    // armed the deferred EPC and corrupted the NEXT trap's return address — u_fetch then
    // stopped after exactly one S<->U trip.
    logic [2:0] dsettle_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) dsettle_q <= 3'b0;
        else          dsettle_q <= {dsettle_q[1:0], (trap | trap_ret_mem | dbg_ret)};
    // REGISTERED ONLY (no combinational trap/trap_ret term): the combinational `trap` here
    // closed a loop trap -> dsettle -> dmmu_serve_mem -> DMMU fault -> exception_mem -> ROB
    // -> trap (Vivado DRC LUTLP-1, 1951 LUTs; Verilator UNOPTFLAT on `trap`). The 3-cycle
    // registered window still covers the privilege settle (the IC FSM itself waits 2).
    wire  dsettle = |dsettle_q;
    // The D$ takes its PA from the DMMU output (.PhysicalAddress -> mem_addr_mem). Lending
    // the DMMU while the LSU has a transaction IN FLIGHT hands that transaction a foreign PA:
    // it cannot complete, the pipeline stall starves the I$ ack, the IC FSM times out and
    // re-requests -> ~200 cycles per instruction (measured: commit=0 90%, 187k fetches for
    // 50k commits). Wait for the LSU to be idle. Safe: an in-flight op finishes on the cache
    // ack, not on retirement, so the hold cannot deadlock it (the EXE-stage variant's
    // circular wait does not apply at MEM).
    assign dmmu_serve_mem = memop_in_mem & ~precheck_done_q & ~precheck_fault_q
                          & ~uncached_stall & ~dsettle & ~lsu_txn_busy;
    wire  dfault_any_now = LSULoadPageFaultM | LSUStoreAmoPageFaultM
                         | LSULoadAccessFaultM | LSUStoreAmoAccessFaultM;
    wire  precheck_clean = dmmu_serve_mem & ~DTLBMissM & ~sel_hptw & ~dfault_any_now;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                            precheck_clean_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr) precheck_clean_q <= 1'b0;
        else                                     precheck_clean_q <= precheck_clean;
    wire  precheck_resolved = precheck_clean & precheck_clean_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                            precheck_done_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr) precheck_done_q <= 1'b0;
        else if (precheck_resolved)              precheck_done_q <= 1'b1;
    wire  precheck_fault_now = dmmu_serve_mem & dfault_any_now;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                            begin precheck_fault_q <= 1'b0; precheck_lpf_q <= 1'b0; precheck_spf_q <= 1'b0; end
        else if (mem_wb_reg_en | mem_wb_reg_clr) begin precheck_fault_q <= 1'b0; precheck_lpf_q <= 1'b0; precheck_spf_q <= 1'b0; end
        else begin
            if (precheck_fault_now)                     precheck_fault_q <= 1'b1;
            if (dmmu_serve_mem & LSULoadPageFaultM)     precheck_lpf_q <= 1'b1;
            if (dmmu_serve_mem & LSUStoreAmoPageFaultM) precheck_spf_q <= 1'b1;
        end
    end
`ifdef DPRECHECK_AF_LATCH
    // DPRECHECK_AF_LATCH (2026-09-14): latch pre-check ACCESS faults like page faults.
    // A DMMU access fault (PMP / unbacked PA) is only visible while dmmu_serve_mem is high;
    // the next cycle precheck_fault_q drops dmmu_serve_mem, so load/store_access_fault_mem
    // fell back to 0 while the fault was still asserted. If MEM was stalled in that single
    // cycle the exception was lost and the store went out anyway (ACT sv39_exceptions_Smode:
    // `sw` to VA 0x140000010 -> PA 0x10 took no trap; probe: saf_mem=1 for one cycle with
    // mem_wb_reg_en=0, then 0, then the store launched on the uncached path).
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                            begin precheck_laf_q <= 1'b0; precheck_saf_q <= 1'b0; end
        else if (mem_wb_reg_en | mem_wb_reg_clr) begin precheck_laf_q <= 1'b0; precheck_saf_q <= 1'b0; end
        else begin
            if (dmmu_serve_mem & `DMMU_LAF)     precheck_laf_q <= 1'b1;
            if (dmmu_serve_mem & `DMMU_SAF) precheck_saf_q <= 1'b1;
        end
    end
`endif
    assign dprecheck_hold = memop_in_mem & ~precheck_done_q & ~precheck_resolved
                          & ~precheck_fault_now & ~precheck_fault_q;
    assign dprecheck_st_pending = dprecheck_hold & mem_write_req_mem;
`ifdef DFAULT_DEFER_EPC
    // The store commits BEFORE it is translated (proved: gating that commit starves the page
    // walker — the LSU then has no address, lsu_va=0, and the walk loops forever). So let it
    // commit, and instead: (1) stall commit of instructions BEHIND it while its pre-check is
    // in flight, so nothing younger retires and nothing gets re-executed by the later sret;
    // (2) deliver the exception to the still-live ROB head; (3) override epc with the store's
    // own PC (captured here while it is still the MEM instruction) so sret re-executes it.
    logic [63:0] dfault_pc_q;
    logic        dfault_armed_q;
    // PAGE FAULTS ONLY. Redirecting every DMMU-flagged fault to the ROB head corrupted the
    // tval of ordinary MEM-stage exceptions: a misaligned load reported mtval=0 (base: the
    // address). Misaligned loads are NOT delegated (medeleg bit 4 clear) — OpenSBI emulates
    // them in M-mode from mtval, so mtval=0 silently returns garbage from PA 0 (silicon fix6:
    // DTB parsing crawled through nonsense with no S-trap). Non-page faults keep the original
    // MEM-stage attribution; only the pre-check's page faults use the deferred path.
`ifdef DPRECHECK_AF_LATCH
    // DPRECHECK_AF_LATCH: DMMU ACCESS faults (PMP / unbacked PA) share the page faults'
    // problem — the pre-checked store's ROB entry can retire before the fault is known, so a
    // plain MEM-stage exception has no live entry and is dropped (probe: saf_mem held until
    // mem_wb_reg_en, no trap). Deliver them via the deferred path too. Misaligned faults stay
    // excluded: they are not DMMU faults (the mtval=0 concern above).
    wire         pf_now      = dmmu_serve_mem & (LSULoadPageFaultM | LSUStoreAmoPageFaultM
                                                | `DMMU_LAF | `DMMU_SAF);
`else
    wire         pf_now      = dmmu_serve_mem & (LSULoadPageFaultM | LSUStoreAmoPageFaultM);
`endif
    logic        pf_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                            pf_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr) pf_q <= 1'b0;
        else if (pf_now)                         pf_q <= 1'b1;
    wire         dfault_fire = pf_now | pf_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                            begin dfault_pc_q <= '0; dfault_armed_q <= 1'b0; end
        else if (trap)                           begin                    dfault_armed_q <= 1'b0; end
        else if (pf_now & ~dfault_armed_q) begin
            dfault_pc_q    <= current_pc_mem;    // still the faulting load/store
            dfault_armed_q <= 1'b1;
        end
    end
    wire  dfault_epc_valid_w = dfault_armed_q;
    // hold back ONLY younger instructions, never the faulting store itself
    // NO commit block. Measured: blocking commit via lsu_rob_stall desynchronises the ROB
    // from the LSU — rob.sv's `commit_store` is NOT gated by lsu_rob_stall, so the store
    // unit consumed the commit (comp_q -> comm_q) while the ROB never retired the head; the
    // head became a store with no queue entry and could never retire (u_fetch wedge at its
    // 2nd trip). The block is also unnecessary here: while the pre-checked store is held in
    // MEM nothing younger can pass MEM, hence nothing younger can retire before the fault is
    // known; the exception then lands on the live head with the store's PC as epc.
    wire  dfault_commit_block = 1'b0;
`endif
`ifdef IFAULT_DELIVER_FIX
    // Armed from a redirect (branch/jal/jalr/mret/sret) until the first fetch that follows it
    // succeeds. fetch_fault_deliver uses it to accept a fetch fault at PC 0, which is otherwise
    // indistinguishable from the IF2 bubble. The fault's epc stays the faulting target PC
    // (cinst_pc): Sail reports ExceptionsSm's jalr @0x80000260 -> PA0 as mepc=0, mtval=0.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            ifault_redirect_armed_q <= 1'b0;
        end else if (trap) begin
            ifault_redirect_armed_q <= 1'b0;
        end else if (pc_sel_mem_v | trap_mret_mem | trap_sret_mem) begin
            ifault_redirect_armed_q <= 1'b1;
        end else if (if_id_reg_en & ifault_redirect_armed_q
                     & (|inst_if2_uncomp) & ~af_if1_now & ~pf_if1_now) begin
            // Successful post-redirect fetch (IF1 saw no fault this advance).
            ifault_redirect_armed_q <= 1'b0;
        end
    end
`endif
`ifdef PTW_AF_ACCESS_TYPE
    // PTW_AF_ACCESS_TYPE (2026-09-14): an access fault on the page-table READ of a data walk takes
    // the type of the ORIGINAL access (Priv spec: implicit PTE accesses raise the exception of the
    // explicit access that caused the walk). While the MEM data access is served and the walker
    // runs, the D-MMU's pmpchecker sees the PTE read and flags a LOAD access fault even for a
    // store (ACT sv39_pmp_on_pte_Smode: PMP-protected page-table page, store -> cause 5, Sail 7).
    // Outside a walk the D-MMU classification is unchanged; attribution is unchanged too.
    wire dmmu_walk_af = sel_hptw & (LSULoadAccessFaultM | LSUStoreAmoAccessFaultM);
    assign dmmu_laf_cls = sel_hptw ? (dmmu_walk_af & ~`DMMU_WR_REQ) : LSULoadAccessFaultM;
    assign dmmu_saf_cls = sel_hptw ? (dmmu_walk_af &  `DMMU_WR_REQ) : LSUStoreAmoAccessFaultM;
`endif
`ifdef STORE_FAULT_CANCEL
    // STORE_FAULT_CANCEL: the pre-checked store faulted -> drop its (already committed) LSU entry
    assign store_fault_cancel_mem = dmmu_serve_mem & mem_write_req_mem & ~is_atomic_mem
                                  & (LSUStoreAmoPageFaultM | `DMMU_SAF);
`endif
    assign lpf_mem_eff = (LSULoadPageFaultM     & dmmu_serve_mem) | precheck_lpf_q;
    assign spf_mem_eff = (LSUStoreAmoPageFaultM & dmmu_serve_mem) | precheck_spf_q;
`endif

    // Determine VIPT usage
    logic dcache_use_vipt;
    // If paging enabled and not in Machine mode (or effective Machine mode), use VIPT
    assign dcache_use_vipt = paging_enabled && (effective_priv < 2'b11);

    // FORCE PIPT if HPTW is active (sel_hptw == 1)
    logic dcache_mode_pipt; // This signal corresponds to your HPTWSel logic
    assign dcache_mode_pipt = sel_hptw ? 1'b1 : ~dcache_use_vipt;

    // // Gating Logic:
    // // If HPTW is active, use HPTW's read signal (hptw_muxed_rw[1]).
    // // If HPTW is inactive, use Core's read (core_mem_read), but GATE it if DTLB miss.
    // logic dcache_req;
    // assign dcache_req = (sel_hptw) ? hptw_muxed_rw[1] : (core_mem_read & ~DTLBMissM);

    // // Stall logic: Requesting but no ACK yet
    // logic dcache_stall_signal;
    // assign dcache_stall_signal = dcache_req & ~dcache_ack_o;


    bit dcache_stall;
    bit [7 : 0] dcache_wstb;
    wire dcache_cpu_accept_o;
    // L2_GIVEUP_FAULT (2026-06-27): dcache refill bus-error / outport-watchdog
    // give-up flag (inport_error_o = error_q). Was unconnected -> silent corruption.
    // (declaration moved up for VCS single-pass; see fwd-decl above)
    bit wait_for_dcache_ready;
    bit [63:0] aligned_wdata;


    always_comb 
        begin
            dcache_wstb = 8'h00;
            if(mem_write_mem && ~DTLBMissM && ~sel_hptw && is_dcacheable)
                begin
                   dcache_wstb = mem_wsel_mem;
                    // case(fun3_mem)
                    //     3'b000: dcache_wstb = 8'h01 << hptw_muxed_addr[2 : 0];      //Store byte
                    //     3'b001: dcache_wstb = 8'h03 << hptw_muxed_addr[2 : 0];      //Store half word
                    //     3'b010: dcache_wstb = 8'h0F << hptw_muxed_addr[2 : 0];      //Store word
                    //     3'b011: dcache_wstb = 8'hFF;                                //Store double word
                    //     default: dcache_wstb = 8'h00;
                    // endcase
                end 
        end


    // ---------------------------------------------------------
    // 1. Request Gating Logic (The Fix)
    // ---------------------------------------------------------
    logic dcache_rd_gated;
    logic [7:0] dcache_wr_gated;

    always_comb begin
        if (sel_hptw) begin
            // HPTW is in control: Pass HPTW signals directly
            dcache_rd_gated = hptw_muxed_rw[1];
            
            // HPTW write strobe (expand single bit to byte enables if needed, 
            // usually HPTW writes 64-bit PTEs so all enables high or based on size)
            // Assuming HPTW writes are full-width or handled internally:
            dcache_wr_gated = hptw_muxed_rw[0] ? 8'hFF : 8'h00; 
        end else begin
            // Core is in control:
            // CRITICAL: Gate the signal if there is a TLB Miss. 
            // The cache must NOT see this request.
`ifdef DPRECHECK_FIX
            // No D$ transaction may START while the DMMU is lent to the MEM-stage pre-check:
            // the D$ takes its PA from the DMMU, so a request accepted now carries the
            // pre-check's PA and can never complete once the port is handed back (measured:
            // I$ and D$ both silent for ~200 cycles right after `serve` drops, every store).
            dcache_rd_gated = core_mem_read & ~DTLBMissM & is_dcacheable & ~dmmu_serve_mem;
            dcache_wr_gated = (DTLBMissM | ~is_dcacheable | dmmu_serve_mem) ? 8'h00 : dcache_wstb;
`else
            dcache_rd_gated = core_mem_read & ~DTLBMissM & is_dcacheable;
            dcache_wr_gated = (DTLBMissM | ~is_dcacheable) ? 8'h00 : dcache_wstb; 
`endif
        end
    end

    always_comb begin
        // if(mem_write_mem)
        //     begin
        //         aligned_wdata = mem_wdata_mem << (hptw_muxed_addr[2:0] * 8);
        //     end
        // else
            aligned_wdata = mem_wdata_mem;
    end


    logic [63:0] dcache_addr_muxed;

    // If HPTW is active, use the HPTW address (which is Physical).
    // If Core is active, use the DMMU Output (mem_addr_mem), which is Physical.
    // NOTE: hptw_muxed_addr is the VA when sel_hptw=0. We must NOT use it then.
    assign dcache_addr_muxed = sel_hptw ? hptw_muxed_addr[63:0] : mem_addr_mem;

`ifdef FENCEI_DCACHE_DRAIN
    // FENCEI_DCACHE_DRAIN (G8): fence.i must make this hart's prior cached stores
    // visible to its own instruction fetch. The D-cache is write-back and the
    // I-cache is a SEPARATE AXI master that refills from DRAM, so freshly-written
    // code sits dirty in the D-cache and the invalidated I-cache refills STALE DRAM.
    // On a fence.i, pulse the D-cache's whole-cache dirty-line write-back FSM exactly
    // once (edge-detect fenceiM, mirroring the I-cache one-shot in rv64imac_top.sv)
    // so the dirty code lines drain to DRAM before the post-fence.i refetch. The
    // refetch/I-cache-refill is held off by fencei_dcache_drain_busy (data_path
    // atomic_unit_stall) until the flush settles. Inert when macro off.
    logic fencei_dc_seen_q;
    logic fencei_dc_flush_pulse;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)        fencei_dc_seen_q <= 1'b0;
        else if (~fenceiM)   fencei_dc_seen_q <= 1'b0;  // re-arm when fence.i leaves MEM
        else if (fenceiM)    fencei_dc_seen_q <= 1'b1;  // latch: pulse consumed
    assign fencei_dc_flush_pulse = fenceiM & ~fencei_dc_seen_q;
`endif

    // --------------------------------------------------------
    // D-CACHE: l2_cache instantiation (cache core only, outport moved here)
    // --------------------------------------------------------
    // Cache core outport wires (256-bit wide, connects to l2_cache_outport)
    wire          cache_mem_out_wr;
    wire          cache_mem_out_rd;
    wire [ 31:0]  cache_mem_out_addr;
    wire [255:0]  cache_mem_out_write_data;
    wire          cache_mem_out_accept;
    wire          cache_mem_out_ack;
`ifdef CT_MULTISRC
    wire          cache_read_done_ms;   // l2_cache_outport read_done_q (real refill-ack pulse) for B tap
`endif
    wire          cache_mem_out_error;
    wire [255:0]  cache_mem_out_read_data;
`ifdef GIVEUP_DETECT
    // Watchdog-timeout taps from l2_cache_outport (GIVEUP_DETECT). read_retry pending =
    // the read watchdog TIMED OUT and RE-ISSUED (the #1 AXI4 same-ID-ownership precondition).
    // These decide whether the bridge-watchdog branch is even ARMED on real boots.
    wire          gd_retry;       // read_retry_q: a re-issue is pending (each timeout)
    wire [3:0]    gd_retry_cnt;   // read_retry_cnt_q (low 4b): retries attempted this txn
`endif

    // Internal AXI signals from l2_cache_outport (cache line bursts)
    wire          cache_axi_awvalid, cache_axi_awready;
    wire [31:0]   cache_axi_awaddr;
    wire [3:0]    cache_axi_awid;
    wire [7:0]    cache_axi_awlen;
    wire [1:0]    cache_axi_awburst;
    wire          cache_axi_wvalid, cache_axi_wready;
    wire [63:0]   cache_axi_wdata;
    wire [7:0]    cache_axi_wstrb;
    wire          cache_axi_wlast;
    wire          cache_axi_bvalid, cache_axi_bready;
    wire [1:0]    cache_axi_bresp;
    wire [3:0]    cache_axi_bid;
    wire          cache_axi_arvalid, cache_axi_arready;
    wire [31:0]   cache_axi_araddr;
    wire [3:0]    cache_axi_arid;
    wire [7:0]    cache_axi_arlen;
    wire [1:0]    cache_axi_arburst;
    wire          cache_axi_rvalid, cache_axi_rready;
    wire [63:0]   cache_axi_rdata;
    wire [1:0]    cache_axi_rresp;
    wire [3:0]    cache_axi_rid;
    wire          cache_axi_rlast;

    // ------------------------------------------------------------------
    // ⚠ DO NOT ENABLE — L2REQ_HOLD_ON_STALL is KNOWN-BAD (2026-07-18). It REGRESSES
    // the HPTW giga-page walk (custom VM test vm_adv_giga_span: gp 1->4 FAIL, isolated
    // to this macro; address-only variant also fails). During an Sv39 walk the L2
    // request address legitimately advances across a stall (consecutive PTE reads /
    // SelHPTW dynamics), so holding it presents a STALE PTE address and corrupts the
    // walk — the mutual-exclusion assumption below is FALSE for HPTW-internal reads.
    // It is also redundant: the in-L2 L2RD_SETTLE_ROWHOLD alone eliminates the read-
    // row settling race (ack_on_atrans -> 0). Kept ifdef-gated + OFF for the record.
    // ------------------------------------------------------------------
    // L2REQ_HOLD_ON_STALL (2026-07-18): hold the L2 request ADDRESS stable
    // whenever the L2 has NOT accepted it (dcache_cpu_accept_o low), so a physical
    // glitch on dcache_addr_muxed cannot move the L2 BRAM read row during a settle
    // bubble / refill stall. This is the upstream half of the read-return upper-byte
    // tear fix (in-L2 half = L2RD_SETTLE_ROWHOLD in l2_cache_core_vipt.sv). The BRAM
    // data-row index is a pure function of inport_addr_i (l2_cache.sv ties BOTH
    // inport_paddr_i and inport_addr_i to it), so holding this one bus pins the row.
    //
    // TIMING / SAFETY. l2req_addr_hold_q captures the presented address on (a) every
    // accepted cycle (accept high) and (b) the FIRST stall cycle (accept falling
    // edge, l2req_first_stall_w) — that first stall cycle carries the genuine new
    // request that triggered the bubble. On subsequent stall cycles the register is
    // FROZEN and PRESENTED, so any mid-stall address change (a silicon glitch) is
    // ignored. In zero-delay sim the address is already held across a stall (the
    // settle stalls work, no tears — proven), so hold_q == live and the mux is a
    // no-op -> BYTE-IDENTICAL, riscv-dv/70-70 unaffected. CANNOT deadlock: only the
    // address VALUE is held; rd/wr/SelHPTW control stay live, so the L2 still accepts
    // when ready and gets the correct (captured) row. Cannot clobber an HPTW takeover:
    // a core L2 request is only presented on a TLB HIT (dcache_rd_gated =
    // core_mem_read & ~DTLBMissM), and sel_hptw walks only on a TLB MISS, so a core
    // request pending-unaccepted and sel_hptw are mutually exclusive — sel_hptw cannot
    // legitimately toggle while a core request is stalled at the L2 (and a stalled
    // HPTW PTE read likewise holds its address until acked). MACRO-OFF: byte-identical.
    // ------------------------------------------------------------------
`ifdef L2REQ_HOLD_ON_STALL
    // LOOP-SAFE: the hold decision is gated by the REGISTERED accept (l2req_accept_q),
    // never the live combinational dcache_cpu_accept_o. dcache_cpu_accept_o depends
    // combinationally on inport_addr_i (the L2 settle-hazard is a function of the live
    // read row), so gating the address mux on the LIVE accept would form a
    // combinational loop (addr -> accept -> hold -> addr). Using the registered accept
    // breaks it and is fully synthesizable.
    //
    // Timing: capture the presented address on every cycle whose PREVIOUS accept was
    // high (l2req_accept_q) or when idle — this includes the FIRST stall cycle (its
    // previous cycle was accepted), so the genuine new request that triggers a bubble
    // is captured live. On the SECOND+ stall cycle (previous accept low) the register
    // is frozen and presented, so a mid-stall glitch cannot move the L2 read row.
    reg  [31:0] l2req_addr_hold_q;
    reg         l2req_mode_hold_q;
    reg         l2req_accept_q;
    wire        l2req_active_w = dcache_rd_gated | (|dcache_wr_gated);
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) l2req_accept_q <= 1'b1;              // reset: behave as "accepted"
        else          l2req_accept_q <= dcache_cpu_accept_o;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin
            l2req_addr_hold_q <= 32'b0;
            l2req_mode_hold_q <= 1'b0;
        end else if (l2req_accept_q || !l2req_active_w) begin
            // capture while the prior cycle was accepted (covers the first stall cycle
            // which carries the new request) or while idle
            l2req_addr_hold_q <= dcache_addr_muxed[31:0];
            l2req_mode_hold_q <= dcache_mode_pipt;
        end
    // Present the FROZEN request on stall cycles after the first (prior accept low).
    wire        l2req_hold_active_w = ~l2req_accept_q & l2req_active_w;
    wire [31:0] dcache_addr_to_l2   = l2req_hold_active_w ? l2req_addr_hold_q : dcache_addr_muxed[31:0];
    wire        dcache_mode_to_l2   = l2req_hold_active_w ? l2req_mode_hold_q : dcache_mode_pipt;
`else
    wire [31:0] dcache_addr_to_l2   = dcache_addr_muxed[31:0];
    wire        dcache_mode_to_l2   = dcache_mode_pipt;
`endif

    cvw_cache_wrap #(
        .AXI_ID(0)
    )
    dcache_inst (
        .clk_i(clk),
        .rst_i(~reset_n),
`ifdef DBG_AXI_MEM
        // Coherency for debug image load: flush the D-cache on debug RESUME so
        // any debug-written data is consistent and no stale line survives. See
        // bug #3 plan (l2_cache: flush_w = !dbg_mode_i & dbg_mode_q).
        .dbg_mode_i(core_halted),
`else
        .dbg_mode_i(1'b0),
`endif
`ifdef FENCEI_DCACHE_DRAIN
`ifdef FENCEI_L1_DRAIN
        .fencei_flush_i(fencei_l1_pulse),
        .fencei_l1_busy_o(fencei_l1_busy),
`else
        .fencei_flush_i(fencei_dc_flush_pulse),
`endif
`endif

        // CPU <-> cache core
        .SelHPTW(dcache_mode_to_l2),
        .inport_addr_i(dcache_addr_to_l2),
        .inport_data_wr_i(aligned_wdata),
        .inport_rd_i(dcache_rd_gated),
        .inport_wr_i(dcache_wr_gated),
        .inport_data_rd_o(dcache_rdata_raw),
        .inport_accept_o(dcache_cpu_accept_o),
        .inport_ack_o(dcache_ack_o),
`ifdef L2_GIVEUP_FAULT
        .inport_error_o(dcache_giveup_error_w),
`else
        .inport_error_o(),
`endif

        // Cache core outport (256-bit, goes to l2_cache_outport)
        .mem_out_wr_o(cache_mem_out_wr),
        .mem_out_rd_o(cache_mem_out_rd),
        .mem_out_addr_o(cache_mem_out_addr),
        .mem_out_write_data_o(cache_mem_out_write_data),
        .mem_out_accept_i(cache_mem_out_accept),
        .mem_out_ack_i(cache_mem_out_ack),
        .mem_out_error_i(cache_mem_out_error),
        .mem_out_read_data_i(cache_mem_out_read_data)
`ifdef HPTW_STORE_ORDER_FIX
        ,.store_settled_o(l2_store_settled)
`endif
`ifdef HPTW_NATIVE_INTACK
        ,.inport_ack_internal_o(dcache_int_ack_o)
`endif
`ifdef STWCAP
        ,.dbg_dw_we_o(dbg_dw_we)
        ,.dbg_dw_strb_o(dbg_dw_strb)
        ,.dbg_dw_addr_o(dbg_dw_addr)
        ,.dbg_dw_state_o(dbg_dw_state)
        ,.dbg_dw_lane_o(dbg_dw_lane)
        ,.dbg_dw_data_o(dbg_dw_data)
`endif
`ifdef L2LKDBG
        ,.dbg_lk_o(dbg_lk)
`endif
`ifdef DIAG_MEM
        ,.dbg_m_rdata_o(dbg_m_rdata)
        ,.dbg_m_data_rd_o(dbg_m_data_rd)
        ,.dbg_m_wdata_o(dbg_m_wdata)
        ,.dbg_m_raddr_o(dbg_m_raddr)
        ,.dbg_m_waddr_o(dbg_m_waddr)
        ,.dbg_m_wbe_o(dbg_m_wbe)
        ,.dbg_m_re_o(dbg_m_re)
        ,.dbg_m_we_o(dbg_m_we)
        ,.dbg_m_ack_o(dbg_m_ack)
        ,.dbg_m_rd_rowtrans_o(dbg_m_rd_rowtrans)
        ,.dbg_m_data_rd_hi_o(dbg_m_data_rd_hi)
        ,.dbg_m_rd_drop_o(dbg_m_rd_drop)
        ,.dbg_m_rd_rowtrans_drop_o(dbg_m_rd_rowtrans_drop)
        ,.dbg_m_wayhit_o(dbg_m_wayhit)
`endif
`ifdef DIAG_CONSUME
        ,.dbg_c_data_r_o(dbg_c_data_r_w)
`endif
    );

`ifdef FENCEI_DCACHE_DRAIN
    // FENCEI_DCACHE_DRAIN (G8): hold the post-fence.i refetch until the D-cache has
    // actually drained its dirty (freshly-written code) lines to DRAM, so the
    // separate I-cache master refills the new code, not stale DRAM. The whole-cache
    // flush FSM takes many cycles (walks all sets, evicts dirty lines); we cannot
    // release on the pulse alone. The cache reports idle/settled via l2_store_settled
    // (high only in STATE_LOOKUP with no pending write). Sequence:
    //   - on the fence.i pulse, ARM the drain (set busy).
    //   - busy holds atomic_unit_stall (via fencei_drain_stall, OR'd into the stall),
    //     keeping the fence.i in MEM and stalling the refetch.
    //   - the flush leaves STATE_LOOKUP (l2_store_settled -> 0); once it walks every
    //     set and returns to STATE_LOOKUP (l2_store_settled -> 1) AND the LSU store
    //     queue is empty (lsu_store_drained), the drain is complete -> clear busy.
    //   - a "started" flag ensures we don't clear on the (still-settled) cycle before
    //     the flush has begun.
    // A bounded watchdog guarantees forward progress even if the cache never reports
    // settled (e.g. an unexpected FSM corner) — it can only RELEASE the stall early,
    // never extend it, so it cannot wedge.
`ifdef FENCEI_L1_DRAIN
`define FENCEI_DRAIN_WDOG_WIDE_ACTIVE
`endif
`ifdef FENCEI_DRAIN_WDOG_WIDE
`define FENCEI_DRAIN_WDOG_WIDE_ACTIVE
`endif
`ifdef FENCEI_DRAIN_WDOG_WIDE_ACTIVE
    // ⭐ FENCEI_DRAIN_WDOG_WIDE (2026-09-05, additive, default-off). ROOT CAUSE of the
    // userspace death on silicon (every process SEGV in ld.so) and of the u_fetch sim
    // gate (silicon_tests/u_fetch, variant E): the 4096-cycle watchdog below RELEASES
    // the post-fence.i refetch while the whole-cache dirty write-back is still running.
    // A full flush is ~(dirty lines x ~80 core cycles) through the 8:1 CDC — tens of
    // thousands of cycles whenever the D$ holds real dirty data (always, under Linux) —
    // so the I-cache refilled the just-written code from STALE DRAM: [IFID] probe saw
    // line 1 correct, line 2+ = 0x00000000. Measured in sim: E (400 dirty lines) wedges,
    // E3 (D$ evicted before fence.i) and E2 (no dirty lines) run 200/200.
    // FIX: the watchdog is a SAFETY NET, not the release condition. 24-bit counter,
    // 2^20 cycles (~0.1 s @10 MHz) — far beyond any legitimate flush, so the refetch is
    // released by fencei_drain_done (cache settled + LSU drained), as designed.
    localparam int FENCEI_DRAIN_WDOG_MAX = 24'd1048576;
    logic        fencei_drain_busy_q;
    logic        fencei_drain_started_q;
    logic [23:0] fencei_drain_wdog_q;
`else
    localparam int FENCEI_DRAIN_WDOG_MAX = 16'd4096;
    logic        fencei_drain_busy_q;
    logic        fencei_drain_started_q;
    logic [15:0] fencei_drain_wdog_q;
`endif
`ifdef FENCEI_L1_DRAIN
    logic [1:0]  fencei_seq_q;
    // (declaration of fencei_l1_pulse moved to the forward-declaration block above)
    // (declaration of fencei_l1_busy moved to the forward-declaration block above)
`endif
    wire         fencei_flush_active = ~l2_store_settled; // cache busy with the flush
`ifdef FENCEI_L1_DRAIN
    wire         fencei_drain_done   = (fencei_seq_q == 2'd2) & ~fencei_l1_pulse & ~fencei_l1_busy & l2_store_settled & lsu_store_drained;
`else
    wire         fencei_drain_done   = fencei_drain_started_q & l2_store_settled & lsu_store_drained;
`endif
    wire         fencei_drain_wdog   = (fencei_drain_wdog_q >= FENCEI_DRAIN_WDOG_MAX);

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            fencei_drain_busy_q    <= 1'b0;
            fencei_drain_started_q <= 1'b0;
`ifdef FENCEI_DRAIN_WDOG_WIDE_ACTIVE
            fencei_drain_wdog_q    <= '0;
`else
            fencei_drain_wdog_q    <= 16'd0;
`endif
        end else if (fencei_dc_flush_pulse) begin
            // (re)arm on every fence.i — drain the just-written code page.
            fencei_drain_busy_q    <= 1'b1;
            fencei_drain_started_q <= 1'b0;
`ifdef FENCEI_DRAIN_WDOG_WIDE_ACTIVE
            fencei_drain_wdog_q    <= '0;
`else
            fencei_drain_wdog_q    <= 16'd0;
`endif
        end else if (fencei_drain_busy_q) begin
`ifdef FENCEI_L1_DRAIN
            // ⭐ FENCEI_L1_DRAIN sequencing: the L2 flush only begins once the L1 has
            // written its dirty lines INTO the L2 (fencei_seq_q==WAIT_L2); "started"
            // then tracks the L2 walk exactly as before.
            if (fencei_flush_active && fencei_seq_q == 2'd2)
                fencei_drain_started_q <= 1'b1;   // L1 flush has begun (cache left ACCESS)
`else
            if (fencei_flush_active)
                fencei_drain_started_q <= 1'b1;   // flush has begun
`endif
`ifdef FENCEI_DRAIN_WDOG_WIDE_ACTIVE
            fencei_drain_wdog_q <= fencei_drain_wdog_q + 1'b1;
`else
            fencei_drain_wdog_q <= fencei_drain_wdog_q + 16'd1;
`endif
`ifdef FENCEI_L1_DRAIN
            if ((fencei_drain_done && fencei_seq_q == 2'd2) || fencei_drain_wdog)
`else
            if (fencei_drain_done || fencei_drain_wdog)
`endif
                fencei_drain_busy_q <= 1'b0;       // drained (or watchdog bail-out)
        end
    end

`ifdef FENCEI_L1_DRAIN
    // ⭐ FENCEI_L1_DRAIN (2026-09-05): the correct fence.i drain is a SEQUENCE.
    //   IDLE(0) -pulse-> WAIT_LSU(1): hold until the LSU store queue has emptied into the
    //   D$ (the youngest stores — the just-written code's last line — were still queued at
    //   fenceiM) -> pulse the CVW D$ whole-cache write-back -> WAIT_L1(2): until the D$
    //   reports FlushDone, is settled again and the LSU is drained -> IDLE.
    //   NOTE the D$ is a SINGLE level: dcache_inst is a cvw_cache_wrap that REPLACED the
    //   old l2_cache (same ports); the old module's drain FSM is no longer instantiated.
    // Measured before the fix (u_fetch E): both drains ended by the 4096-cycle WATCHDOG
    // with the L1 never flushed (cvw_cache_wrap ignored fencei_flush_i) -> I$ refilled
    // line 2 of the code page as 0x00000000 from stale DRAM.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            fencei_seq_q <= 2'd0; fencei_l1_pulse <= 1'b0;
        end else begin
            fencei_l1_pulse <= 1'b0;
            if (fencei_dc_flush_pulse)                       fencei_seq_q <= 2'd1;
            else if (fencei_drain_wdog)                      fencei_seq_q <= 2'd0;   // safety net
            else case (fencei_seq_q)
                2'd1: if (lsu_store_drained) begin fencei_seq_q <= 2'd2; fencei_l1_pulse <= 1'b1; end
                2'd2: if (fencei_drain_done)                 fencei_seq_q <= 2'd0;
                default: ;
            endcase
        end
    end
`endif

    // Stall term OR'd into atomic_unit_stall (see below). Holds the MEM stage / the
    // fence.i refetch until the drain completes. Constant-0 when the macro is off.
    wire fencei_drain_stall = fencei_drain_busy_q & ~fencei_drain_wdog;

`ifdef FENCEI_ICACHE_POSTDRAIN
    // FENCEI_ICACHE_POSTDRAIN (2026-09-14): second I-cache invalidate at drain RELEASE.
    // The fence.i entry pulse (FENCEI_ICACHE_INVAL) invalidates the I$ when fence.i reaches
    // MEM, but fenceiM holds redirect_now/next_pc=pc+4 for the whole drain, so the I$
    // immediately REFILLS the next code line from DRAM -- before the D$ has written the
    // patched code back. After the drain that stale line is still valid and is executed.
    // Seen on ACT Zifencei-fence.i-00: I$ read of 0x80000090 at t=5.090e9, D$ writeback of
    // the patched word at t=5.152e9, drain DONE at t=5.567e9, decode of the stale word.
    // Pulse on the cycle busy clears: the stall and fenceiM (so redirect_now) are still
    // high, exactly like the entry pulse, and DRAM now holds the patched code.
    assign fencei_icache_reinval = fencei_drain_busy_q & (fencei_drain_done | fencei_drain_wdog)
`ifdef FENCEI_L1_DRAIN
                                   & ((fencei_seq_q == 2'd2) | fencei_drain_wdog)
`endif
                                   & ~fencei_dc_flush_pulse;
`endif
`endif

    // --------------------------------------------------------
    // l2_cache_outport: Converts 256-bit cache line ops to 64-bit AXI bursts
    // (Moved here from inside l2_cache wrapper)
    // --------------------------------------------------------
    l2_cache_outport #(
        .AXI_ID(0)
    )
    dcache_outport_inst (
        .clk_i(clk),
        .rst_i(~reset_n),

        // Cache core <-> outport
        .inport_wr_i(cache_mem_out_wr),
        .inport_rd_i(cache_mem_out_rd),
        .inport_addr_i(cache_mem_out_addr),
        .inport_write_data_i(cache_mem_out_write_data),
        .inport_accept_o(cache_mem_out_accept),
        .inport_ack_o(cache_mem_out_ack),
        .inport_error_o(cache_mem_out_error),
        .inport_read_data_o(cache_mem_out_read_data),

        // AXI master out (cache line bursts)
        .outport_awvalid_o(cache_axi_awvalid),
        .outport_awaddr_o(cache_axi_awaddr),
        .outport_awid_o(cache_axi_awid),
        .outport_awlen_o(cache_axi_awlen),
        .outport_awburst_o(cache_axi_awburst),
        .outport_wvalid_o(cache_axi_wvalid),
        .outport_wdata_o(cache_axi_wdata),
        .outport_wstrb_o(cache_axi_wstrb),
        .outport_wlast_o(cache_axi_wlast),
        .outport_bready_o(cache_axi_bready),
        .outport_arvalid_o(cache_axi_arvalid),
        .outport_araddr_o(cache_axi_araddr),
        .outport_arid_o(cache_axi_arid),
        .outport_arlen_o(cache_axi_arlen),
        .outport_arburst_o(cache_axi_arburst),
        .outport_rready_o(cache_axi_rready),

        .outport_awready_i(cache_axi_awready),
        .outport_wready_i(cache_axi_wready),
        .outport_bvalid_i(cache_axi_bvalid),
        .outport_bresp_i(cache_axi_bresp),
        .outport_bid_i(cache_axi_bid),
        .outport_arready_i(cache_axi_arready),
        .outport_rvalid_i(cache_axi_rvalid),
        .outport_rdata_i(cache_axi_rdata),
        .outport_rresp_i(cache_axi_rresp),
        .outport_rid_i(cache_axi_rid),
        .outport_rlast_i(cache_axi_rlast)
`ifdef RFLPROBE
        ,.dbg_rf_araddr_o(dbg_rf_araddr)
        ,.dbg_rf_arvalid_o(dbg_rf_arvalid)
        ,.dbg_rf_arready_o(dbg_rf_arready)
        ,.dbg_rf_rvalid_o(dbg_rf_rvalid)
        ,.dbg_rf_rready_o(dbg_rf_rready)
        ,.dbg_rf_rlast_o(dbg_rf_rlast)
        ,.dbg_rf_rresp_o(dbg_rf_rresp)
        ,.dbg_rf_read_active_o(dbg_rf_read_active)
        ,.dbg_rf_read_beat_o(dbg_rf_read_beat)
        ,.dbg_rf_read_done_o(dbg_rf_read_done)
        ,.dbg_rf_read_error_o(dbg_rf_read_error)
        ,.dbg_rf_read_block_o(dbg_rf_read_block)
        ,.dbg_rf_req_valid_o(dbg_rf_req_valid)
        ,.dbg_rf_req_rd_o(dbg_rf_req_rd)
        ,.dbg_rf_req_accept_o(dbg_rf_req_accept)
        ,.dbg_rf_wr_active_o(dbg_rf_wr_active)
        ,.dbg_rf_wr_pending_o(dbg_rf_wr_pending)
        ,.dbg_rf_wdog_o(dbg_rf_wdog)
        ,.dbg_rf_retry_o(dbg_rf_retry)
        ,.dbg_rf_retry_cnt_o(dbg_rf_retry_cnt)
        ,.dbg_rf_giveup_o(dbg_rf_giveup)
`elsif GIVEUP_DETECT
        ,.gd_wdog_retry_o(gd_retry)
        ,.gd_wdog_retry_cnt_o(gd_retry_cnt)
`endif
`ifdef CT_MULTISRC
        ,.ct_read_done_o(cache_read_done_ms)   // B (bridge) tap: real refill-ack pulse
`endif
    );

`ifdef WBPROBE2
    // ----------------------------------------------------------------
    // WBPROBE2 — core-side L2 outport AXI WRITE/READ handshake taps.
    // Pure-observation mark_debug'd wires (no functional effect). These are the
    // cache_axi_* nets right at the outport output, i.e. the very first point
    // the core-side write transaction is presented to the AXI fabric.
    // ----------------------------------------------------------------
    (* mark_debug = "true" *) wire        wbdbg_dp_awvalid = cache_axi_awvalid;
    (* mark_debug = "true" *) wire        wbdbg_dp_awready = cache_axi_awready;
    (* mark_debug = "true" *) wire        wbdbg_dp_wvalid  = cache_axi_wvalid;
    (* mark_debug = "true" *) wire        wbdbg_dp_wready  = cache_axi_wready;
    (* mark_debug = "true" *) wire        wbdbg_dp_wlast   = cache_axi_wlast;
    (* mark_debug = "true" *) wire        wbdbg_dp_bvalid  = cache_axi_bvalid;
    (* mark_debug = "true" *) wire        wbdbg_dp_bready  = cache_axi_bready;
    (* mark_debug = "true" *) wire        wbdbg_dp_arvalid = cache_axi_arvalid;
    (* mark_debug = "true" *) wire        wbdbg_dp_arready = cache_axi_arready;
    (* mark_debug = "true" *) wire [31:0] wbdbg_dp_awaddr  = cache_axi_awaddr;
`endif

    // --------------------------------------------------------
    // Connect cache AXI directly to dcache_axi output ports
    // --------------------------------------------------------
    assign dcache_axi_awvalid_o  = cache_axi_awvalid;
    assign cache_axi_awready     = dcache_axi_awready_i;
    assign dcache_axi_awaddr_o   = cache_axi_awaddr;
    assign dcache_axi_awid_o     = cache_axi_awid;
    assign dcache_axi_awlen_o    = cache_axi_awlen;
    assign dcache_axi_awburst_o  = cache_axi_awburst;
    assign dcache_axi_wvalid_o   = cache_axi_wvalid;
    assign cache_axi_wready      = dcache_axi_wready_i;
    assign dcache_axi_wdata_o    = cache_axi_wdata;
    assign dcache_axi_wstrb_o    = cache_axi_wstrb;
    assign dcache_axi_wlast_o    = cache_axi_wlast;
    assign cache_axi_bvalid      = dcache_axi_bvalid_i;
    assign dcache_axi_bready_o   = cache_axi_bready;
    assign cache_axi_bresp       = dcache_axi_bresp_i;
    assign cache_axi_bid         = dcache_axi_bid_i;
    assign dcache_axi_arvalid_o  = cache_axi_arvalid;
    assign cache_axi_arready     = dcache_axi_arready_i;
    assign dcache_axi_araddr_o   = cache_axi_araddr;
    assign dcache_axi_arid_o     = cache_axi_arid;
    assign dcache_axi_arlen_o    = cache_axi_arlen;
    assign dcache_axi_arburst_o  = cache_axi_arburst;
    assign cache_axi_rvalid      = dcache_axi_rvalid_i;
    assign dcache_axi_rready_o   = cache_axi_rready;
    assign cache_axi_rdata       = dcache_axi_rdata_i;
    assign cache_axi_rresp       = dcache_axi_rresp_i;
    assign cache_axi_rid         = dcache_axi_rid_i;
    assign cache_axi_rlast       = dcache_axi_rlast_i;

    // ================================================================
    // UNCACHED AXI MASTER - For peripheral (non-cacheable) accesses
    // Single-beat AXI transactions bypassing the D-cache entirely
    // Directly connected to uncached_axi_* output ports -> sb master
    // port of AXI interconnect -> io slave -> AXI2WB bridge -> WB
    // ================================================================

    // Determine if current request is uncached (and not HPTW)
    logic uncached_req_active;
    // UCDBG: mark_debug the uncached-store FSM regs for the silicon-only
    // UNCACHED-STORE-WEDGE ILA (ILA_UNCSTORE). Reveals whether the FSM ever
    // leaves UC_IDLE and which handshake wait-state it wedges in. Gated so
    // production stays clean. TEMPORARY — see TEMPORARY_FPGA_CHANGES.md.
    `UCDBG logic uncached_rd_req;
    `UCDBG logic uncached_wr_req;
    `UCDBG logic uc_done_q;  // Stays set after transaction completes until instruction drains
`ifdef HPTW_UC_SETTLE
    // HPTW_UC_SETTLE (2026-06-22): silicon PLIC-read wedge fix. The FIRST PLIC access in
    // Linux is DTLB-miss -> HPTW walk (sel_hptw=1) -> TLB fill -> re-lookup HIT -> sel_hptw
    // drops -> UC fires the SAME cycle. A bare-metal physical access (no walk, DTLBMissM=0
    // always) fires from a settled bus and WORKS on silicon (proven: s11=0xFF); the
    // post-walk UC access wedges (no R beat -> MMIO_HPTW_WDOG -> scause=5) because the
    // DMMU PA/is_dcacheable + xbar state are still settling the cycle sel_hptw drops. Fix:
    // hold the uncached fire for ONE cycle after the walk ends so they settle before the
    // uncached AR is issued. Affects ONLY TLB-miss MMIO accesses (rare); TLB-hit MMIO and
    // the entire cached path are untouched (sel_hptw was already 0 -> uc_settle_ok=1).
    logic sel_hptw_q_uc;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) sel_hptw_q_uc <= 1'b0;
        else          sel_hptw_q_uc <= sel_hptw;
    end
    wire uc_settle_ok = ~(~sel_hptw & sel_hptw_q_uc); // 0 ONLY the cycle the walk just ended
`else
    wire uc_settle_ok = 1'b1;
`endif
`ifdef DPRECHECK_FIX
    // DPRECHECK_FIX part 3 (2026-09-06): while the DMMU is LENT to the MEM-stage pre-check,
    // `is_dcacheable` and the D$ PA both come from the PRE-CHECKED instruction, not from the
    // LSU's pending transaction. The cached request was masked (dcache_rd_gated/wr_gated) but
    // the uncached twins were not, so a committed CACHEABLE store could be re-classified
    // uncached and issued with a foreign PA. Measured reachable: 1199 lend-cycles on the
    // MMIO gate, 599 of them asserting uncached_wr_req. Mask them the same way.
    wire dprecheck_uc_block = dmmu_serve_mem;
`else
    wire dprecheck_uc_block = 1'b0;
`endif
`ifdef UC_SPEC_GUARD
    // AUDIT-FIX MP2 (cva6 load_unit.sv:265-266 "check if load is speculative and non
    // idempotent, if it is then stall and wait for branch result"): hold a non-
    // idempotent (IO/MMIO) uncached READ until the MEM-stage op is non-speculative,
    // i.e. it is the OLDEST in-flight instruction (its ROB id == the ROB head). Until
    // then a younger wrong-path read could pop a PLIC claim / clear a W1C reg and then
    // be flushed. A read to an idempotent region (no side effect) is unaffected; stores
    // and writes are unaffected (the store queue already only commits at ROB head).
    wire uc_mem_is_oldest = (rob_id_mem == rob_head);
    wire uc_spec_block    = ~is_didempotent & ~uc_mem_is_oldest;
    assign uncached_rd_req = ~sel_hptw & core_mem_read  & ~DTLBMissM & ~is_dcacheable & ~uc_done_q & ~uc_spec_block & uc_settle_ok & ~dprecheck_uc_block;
`else
    assign uncached_rd_req = ~sel_hptw & core_mem_read  & ~DTLBMissM & ~is_dcacheable & ~uc_done_q & uc_settle_ok & ~dprecheck_uc_block;
`endif
    assign uncached_wr_req = ~sel_hptw & mem_write_mem  & ~DTLBMissM & ~is_dcacheable & ~uc_done_q & uc_settle_ok & ~dprecheck_uc_block;
    assign uncached_req_active = uncached_rd_req | uncached_wr_req;

    // Uncached AXI FSM states
    typedef enum logic [2:0] {
        UC_IDLE,
        UC_AR_WAIT,     // Waiting for AR handshake
        UC_R_WAIT,      // Waiting for R data
        UC_AW_WAIT,     // Waiting for AW handshake
        UC_W_WAIT,      // Waiting for W handshake
        UC_B_WAIT       // Waiting for B response
    } uc_state_t;

    `UCDBG uc_state_t uc_state_q;
    uc_state_t uc_state_d;
    logic [63:0] uc_rdata_q;
    // uc_ack_q declared earlier (forward declaration before LSU instance)
    logic        uc_error_q;

    // Registered request info (latched when starting transaction)
    logic [31:0] uc_addr_q;
    logic [63:0] uc_wdata_q;
    logic [7:0]  uc_wstrb_q;
    logic        uc_is_write_q;
`ifdef UC_AXSIZE_REAL
    // AUDIT-FIX MP4 (axi_intercon.vh:187 AxSIZE hard-tied to 3; bridge
    // aximrd2wbsp.v:260,301 derives o_wb_sel purely from AxSIZE). Latch the real
    // architectural access size = fun3[1:0] (00=B,01=H,10=W,11=D) at issue so the
    // uncached master presents the true AxSIZE and the WB bridge produces a precise
    // read SEL instead of a blanket 0xFF over-read of side-effecting peripherals.
    logic [2:0]  uc_size_q;
`endif

    // Uncached AXI output registers
    `UCDBG logic uc_awvalid_q;
    `UCDBG logic uc_wvalid_q;
    `UCDBG logic uc_arvalid_q;

`ifdef UC_FLUSH_AXI_SAFE
    // AUDIT-FIX MP1 (AXI4 §A3.2.1; cva6 load_unit.sv:156 ldbuf_flushed): once AxVALID
    // is asserted a master MUST hold it until the handshake (xREADY) completes — it
    // may not deassert VALID on its own. The old flush branch dropped uc_arvalid_q /
    // uc_awvalid_q / uc_wvalid_q unconditionally on flush_rst, violating the protocol
    // when a branch resolved while a speculative uncached beat was mid-handshake (the
    // bridge could then orphan an R/B beat → RID/data mis-pairing on the next UC txn,
    // the "wrong-PA on READ" failure class). Like CVA6, we DON'T abort an in-flight
    // request: set uc_flushed_q, let the AXI transaction COMPLETE on the bus, then
    // discard the returned data (no uc_ack_q). Only when no Ax/W is outstanding do we
    // take the original cheap abort.
    logic uc_flushed_q;
`endif

    // uc_done_q: prevents the same MEM-stage instruction from re-firing UC
    // after its transaction completes. Latches the rob_id of the firing
    // instruction so back-to-back uncached MMIO ops with no idle bubble in
    // MEM (e.g. a load immediately followed by another load) still allow
    // the next instruction to fire — the old `~uc_raw_rd_req & ~uc_raw_wr_req`
    // clear required core_mem_read/mem_write_mem to drop, which doesn't
    // happen when the LSU has the next load in queue ready right after ack.
    logic uc_raw_rd_req, uc_raw_wr_req;
    assign uc_raw_rd_req = ~sel_hptw & core_mem_read & ~DTLBMissM & ~is_dcacheable;
    assign uc_raw_wr_req = ~sel_hptw & mem_write_mem & ~DTLBMissM & ~is_dcacheable;

    // Detect a UC fire this cycle (UC FSM transitioning out of IDLE because
    // a new rd/wr request was accepted). Used to latch the firing rob_id.
    wire uc_fire_now = (uc_state_q == UC_IDLE) & ~uc_ack_q &
                       (uncached_rd_req | uncached_wr_req);

    logic [$clog2(ROB_DEPTH)-1:0] uc_busy_rob_id_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_done_q        <= 1'b0;
            uc_busy_rob_id_q <= '0;
        end else if (flush_rst) begin
            uc_done_q        <= 1'b0;
            uc_busy_rob_id_q <= '0;
        end else begin
            // Latch firing rob_id when UC accepts a new request.
            if (uc_fire_now)
                uc_busy_rob_id_q <= rob_id_mem;
            // uc_done_q transitions
            if (uc_ack_q)
                uc_done_q <= 1'b1;
            else if (~uc_raw_rd_req & ~uc_raw_wr_req)
                uc_done_q <= 1'b0;
            else if (uc_done_q && (rob_id_mem != uc_busy_rob_id_q))
                uc_done_q <= 1'b0;
        end
    end

`ifdef MMIO_HPTW_WDOG
    // ============================================================
    // MMIO_HPTW_WDOG — UC-FSM watchdog (silicon S-mode MMIO hang)
    // ============================================================
    // The uncached load/store FSM's only exit from a WAIT state is the AXI
    // handshake it is waiting on (arready/rvalid/awready/wready/bvalid). On
    // silicon, the first S-mode PLIC access (kernel init_IRQ ioremap) wedges
    // forever if the uncached MMIO transaction never acks — there is NO timeout
    // on this path, so the core freezes silently (DM reads time out with
    // abstractcs busy) and the console cannot tell us which phase hung.
    //
    // Fix: a saturating counter that increments every cycle the FSM is in any
    // WAIT state (UC_AR_WAIT/UC_R_WAIT/UC_AW_WAIT/UC_W_WAIT[merged into AW]/
    // UC_B_WAIT). On timeout (UC_WDOG_TIMEOUT_BIT, 65536 cyc — far longer than
    // any legit MMIO, which acks in <10), force the FSM to COMPLETE with an
    // ERROR: assert uc_ack_q (release uncached_stall so the pipeline advances)
    // and latch a sticky watchdog-fault (uc_wdog_fault_q) + the stuck MMIO
    // address (uc_wdog_addr_q = uc_addr_q) + direction (uc_wdog_is_write_q).
    // That fault is fed to the exception_encoder as a load/store access-fault
    // (scause 5 load / 7 store) with stval = the stuck MMIO PA (0x21xxxxxx for
    // the PLIC), so the kernel oops prints PC + stval over the SBI/UART console.
    // Mirrors the L2_OUTPORT_WDOG pattern (axi_mig_id_adapter.sv:320-337,
    // l2_cache_outport.sv:196). Counter never fires in normal operation, so the
    // macro-on path is behaviourally identical on real traffic; macro-off path
    // is byte-identical (everything here is `ifdef-gated).
`ifndef UC_WDOG_TIMEOUT_BIT
`define UC_WDOG_TIMEOUT_BIT 16    // trips at 65536 core_clk cycles
`endif
    logic [`UC_WDOG_TIMEOUT_BIT:0] uc_wdog_q;
    logic                          uc_wdog_to_w;
    wire   uc_in_wait = (uc_state_q != UC_IDLE);
    assign uc_wdog_to_w = uc_in_wait & uc_wdog_q[`UC_WDOG_TIMEOUT_BIT];
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                         uc_wdog_q <= '0;
        else if (!uc_in_wait || uc_ack_q)     uc_wdog_q <= '0;   // idle or completing: reset
        else if (uc_wdog_to_w)                uc_wdog_q <= '0;   // tripped: reset
        else if (!uc_wdog_q[`UC_WDOG_TIMEOUT_BIT])
                                              uc_wdog_q <= uc_wdog_q + 1'b1;  // saturate
    end

    // Sticky watchdog-fault latch: held until the resulting trap flushes the
    // pipeline (flush_rst | trap), so the access-fault is captured into the ROB
    // and committed before it clears. Address/direction captured at the moment
    // the watchdog trips.
    logic        uc_wdog_fault_q;
    logic [31:0] uc_wdog_addr_q;
    logic        uc_wdog_is_write_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_wdog_fault_q    <= 1'b0;
            uc_wdog_addr_q     <= '0;
            uc_wdog_is_write_q <= 1'b0;
        end else if (flush_rst || trap) begin
            uc_wdog_fault_q    <= 1'b0;   // trap took it: clear
            uc_wdog_addr_q     <= '0;
            uc_wdog_is_write_q <= 1'b0;
        end else if (uc_wdog_to_w) begin
            uc_wdog_fault_q    <= 1'b1;
            uc_wdog_addr_q     <= uc_addr_q;
            uc_wdog_is_write_q <= uc_is_write_q;
        end
    end
`endif

`ifdef UC_RSKID
    // ============================================================
    // UC_RSKID — uncached read-return skid latch (silicon S-mode PLIC freeze)
    // ============================================================
    // Silicon root cause: the UC FSM asserts uncached_axi_rready_o ONLY in
    // UC_R_WAIT (the hw068 gate below), but the xbar uses LatencyMode
    // CUT_ALL_AX (axi_intercon.sv:210) which registers AX but NOT the R
    // channel. So the R beat's RVALID can arrive on the SAME cycle the FSM is
    // still in UC_AR_WAIT (AR accepted and R returned with 0-cycle AR->R
    // latency), or as a single-cycle/skewed pulse during the UC_AR_WAIT->
    // UC_R_WAIT transition where RREADY is momentarily low. With an
    // un-registered R channel a single-cycle RVALID that is not captured (no
    // RREADY) is LOST and the FSM wedges in UC_R_WAIT forever -> uncached_stall
    // stuck high -> core frozen. The UART "works" because its traffic is
    // WRITES (B carries no data and B is held); the PLIC's first op is a READ.
    //
    // Fix (AXI-compliant, read-path only, write path untouched): a 1-deep skid
    // latch on the R channel. RREADY is asserted whenever the skid is EMPTY and
    // we are in a read transaction (BOTH UC_AR_WAIT and UC_R_WAIT), so a
    // 0-cycle / skewed RVALID can NEVER be missed regardless of AR->R timing.
    // When (rvalid & rready) the data+resp are LATCHED into the skid and a
    // pending flag is set; the FSM then consumes the skid (capture uc_rdata_q,
    // pulse uc_ack_q, return to UC_IDLE) in whichever WAIT state it is in. The
    // skid holds the beat until the FSM consumes it, so it is never dropped.
    // macro-off path is byte-identical (everything here is `ifdef-gated and the
    // rready/FSM-capture below switch on `ifdef UC_RSKID).
    logic        uc_rskid_full_q;   // a captured R beat is pending consume
    logic [63:0] uc_rskid_data_q;   // latched RDATA
    logic        uc_rskid_err_q;    // latched |RRESP

    // We are in a read transaction whose R beat we must be ready to capture.
    wire uc_rd_inflight = (uc_state_q == UC_AR_WAIT) | (uc_state_q == UC_R_WAIT);
    // RREADY: ready to accept R whenever the skid is empty during a read txn.
    wire uc_rskid_rready = uc_rd_inflight & ~uc_rskid_full_q;
    // R beat accepted into the skid this cycle.
    wire uc_rskid_accept = uncached_axi_rvalid_i & uc_rskid_rready;
    // A beat is available for the FSM to consume (held OR accepted this cycle).
`ifdef UCDROP_INJECT
    // RED GATE (2026-08-05): drop ONE uncached read response, permanently, to test whether the
    // UC/MMIO FSM's total absence of a timeout is a sufficient cause of the silent wedge.
    // UC_R_WAIT/UC_AR_WAIT exit ONLY on the AXI handshake — there is no give-up — so a single
    // lost R beat should park the FSM forever, uc_ack_q never pulses, the load never completes,
    // and the ROB head wedges with NO fault. Expected: classifier code 5 AND uc_state != UC_IDLE.
    logic [31:0] ucdrop_cnt_q;
    logic        ucdrop_armed_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin
            ucdrop_cnt_q   <= '0;
            ucdrop_armed_q <= 1'b0;
        end else begin
            if (uc_rskid_full_q | (uncached_axi_rvalid_i & uc_rskid_rready))
                ucdrop_cnt_q <= ucdrop_cnt_q + 32'd1;
            if (ucdrop_cnt_q == 32'd8) ucdrop_armed_q <= 1'b1;   // latch: swallow from here on
        end
    wire uc_rskid_avail  = (uc_rskid_full_q | uc_rskid_accept) & ~ucdrop_armed_q;
`else
    wire uc_rskid_avail  = uc_rskid_full_q | uc_rskid_accept;
`endif
    // Combined data/error the FSM captures (held value, or the fresh beat).
    wire [63:0] uc_rskid_rdata = uc_rskid_full_q ? uc_rskid_data_q
                                                 : uncached_axi_rdata_i;
    wire        uc_rskid_rerr  = uc_rskid_full_q ? uc_rskid_err_q
                                                 : (|uncached_axi_rresp_i);

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_rskid_full_q <= 1'b0;
            uc_rskid_data_q <= '0;
            uc_rskid_err_q  <= 1'b0;
        end else if (flush_rst) begin
            uc_rskid_full_q <= 1'b0;     // abort: drop any held beat on flush
            uc_rskid_data_q <= '0;
            uc_rskid_err_q  <= 1'b0;
        end else begin
            // Latch a newly accepted beat. The FSM consumes uc_rskid_avail in
            // the SAME cycle (it goes to UC_IDLE + pulses uc_ack_q), so a beat
            // accepted while uc_rd_inflight is consumed combinationally and the
            // held flag need only stay set if the FSM was NOT in a read WAIT
            // state when it arrived (cannot happen: accept requires inflight).
            if (uc_rskid_accept) begin
                // Consumed this cycle by the FSM (avail -> IDLE), so don't hold.
                uc_rskid_full_q <= 1'b0;
                uc_rskid_data_q <= uncached_axi_rdata_i;
                uc_rskid_err_q  <= |uncached_axi_rresp_i;
            end else if (uc_rskid_full_q) begin
                // Held beat consumed by the FSM the cycle it sampled avail.
                uc_rskid_full_q <= 1'b0;
            end
        end
    end
`endif

`ifdef UC_BSKID
    // ============================================================
    // UC_BSKID — uncached WRITE-response (B) skid latch (silicon store wedge)
    // ============================================================
    // Write-path twin of UC_RSKID. The xbar uses LatencyMode CUT_ALL_AX
    // (axi_intercon.sv:210 = DemuxAw|DemuxAr|MuxAw|MuxAr) which registers ONLY
    // the AW/AR channels — the B channel is NOT registered. So the write-response
    // BVALID can arrive with 0-cycle latency relative to W acceptance, i.e. while
    // the UC FSM is still in UC_AW_WAIT (it has not yet advanced to UC_B_WAIT).
    // The UC_AW_WAIT branch only consumes awready/wready, NOT bvalid; if BVALID is
    // presented un-held (or as a skewed single-cycle pulse) on that boundary it is
    // MISSED, the FSM advances to UC_B_WAIT, and waits forever for a B that already
    // came and went -> uncached_stall stuck high -> core frozen on the store. This
    // is the silicon UNCACHED-MMIO-STORE wedge (scrtest2 sw->SCR, OpenSBI's first
    // UART write): MMIO_HPTW_WDOG then trips at 65536 cyc and traps store-access-
    // fault, OpenSBI retries, re-wedges -> the "memory-access-slowness"/no-banner.
    // The 06-13 handoff already flagged UC_AW_WAIT as the store-unique top suspect;
    // tb/tb_uc_bskid.sv reproduces the wedge and proves this fix clears it.
    //
    // Fix (AXI-compliant, write-path only, read path untouched): a 1-deep skid
    // latch on the B channel. BREADY is asserted whenever the skid is EMPTY and we
    // are in a write transaction (BOTH UC_AW_WAIT and UC_B_WAIT), so a 0-cycle /
    // skewed BVALID can NEVER be missed regardless of W->B timing. When
    // (bvalid & bready) the resp is LATCHED into the skid; the FSM consumes it
    // (pulse uc_ack_q, return to UC_IDLE) in whichever WAIT state it is in. macro-
    // off path is byte-identical (everything here is `ifdef-gated).
    logic uc_bskid_full_q;   // a captured B beat is pending consume
    logic uc_bskid_err_q;    // latched |BRESP

    // In a write transaction whose B beat we must be ready to capture.
    wire uc_wr_inflight  = (uc_state_q == UC_AW_WAIT) | (uc_state_q == UC_B_WAIT);
    // BREADY: ready to accept B whenever the skid is empty during a write txn.
    wire uc_bskid_bready = uc_wr_inflight & ~uc_bskid_full_q;
    // B beat accepted into the skid this cycle.
    wire uc_bskid_accept = uncached_axi_bvalid_i & uc_bskid_bready;
    // A beat is available for the FSM to consume (held OR accepted this cycle).
    wire uc_bskid_avail  = uc_bskid_full_q | uc_bskid_accept;
    wire uc_bskid_berr   = uc_bskid_full_q ? uc_bskid_err_q
                                           : (|uncached_axi_bresp_i);

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_bskid_full_q <= 1'b0;
            uc_bskid_err_q  <= 1'b0;
        end else if (flush_rst) begin
            uc_bskid_full_q <= 1'b0;     // abort: drop any held beat on flush
            uc_bskid_err_q  <= 1'b0;
        end else begin
            if (uc_bskid_accept) begin
                // Consumed this cycle by the FSM (avail -> IDLE), so don't hold.
                uc_bskid_full_q <= 1'b0;
                uc_bskid_err_q  <= |uncached_axi_bresp_i;
            end else if (uc_bskid_full_q) begin
                uc_bskid_full_q <= 1'b0;
            end
        end
    end
`endif

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_state_q   <= UC_IDLE;
            uc_rdata_q   <= '0;
            uc_ack_q     <= 1'b0;
            uc_error_q   <= 1'b0;
            uc_addr_q    <= '0;
            uc_wdata_q   <= '0;
            uc_wstrb_q   <= '0;
            uc_is_write_q <= 1'b0;
            uc_awvalid_q <= 1'b0;
            uc_wvalid_q  <= 1'b0;
            uc_arvalid_q <= 1'b0;
`ifdef UC_AXSIZE_REAL
            uc_size_q    <= 3'b011;  // AUDIT-FIX MP4: default 8B
`endif
`ifdef UC_FLUSH_AXI_SAFE
            uc_flushed_q <= 1'b0;    // AUDIT-FIX MP1
`endif
        end else begin
            uc_ack_q   <= 1'b0;  // default: single-cycle pulse
            uc_error_q <= 1'b0;

            case (uc_state_q)
                UC_IDLE: begin
                    if (~uc_ack_q & uncached_rd_req) begin
                        // hw065 read fix: same addr[2] loss as the store path, but loads
                        // have no byte strobe. Recover addr[2] from mem_addr_mem_virt[2]
                        // (the un-aligned LSU effective address) so uncached MMIO reads
                        // (e.g. OpenSBI polling LSR @0x14, addr[2]=1) hit the right reg.
                        uc_addr_q    <= {mem_addr_mem[31:3], mem_addr_mem_virt[2], 2'b00};
                        uc_is_write_q <= 1'b0;
`ifdef UC_AXSIZE_REAL
                        uc_size_q    <= {1'b0, fun3_mem[1:0]}; // AUDIT-FIX MP4: real load size
`endif
                        uc_arvalid_q <= 1'b1;
                        uc_state_q   <= UC_AR_WAIT;
                    end else if (~uc_ack_q & uncached_wr_req) begin
                        // hw065 fix: the uncached store address reaches the bridge
                        // 8-byte-ALIGNED (mem_addr_mem[2:0]=0 for the awsize=3 AXI txn),
                        // so the bridge's io_captured_addr loses addr[2] and routes
                        // addr[2]=1 register writes to the wrong (read-only) register
                        // -> dropped. Silicon-proven by regmap (SCR@0x1C -> reg6/MSR).
                        // Recover addr[2] from the byte strobe (mem_wsel_mem[4]=high
                        // nibble = addr[2]=1), mirroring the DM hw047 address fix.
`ifdef UC_WADDR_8B_FIX
                        // UC_WADDR_8B_FIX (2026-09-14): addr[2]=1 only when the store STARTS in the
                        // upper half. An 8-byte store (wsel=0xFF) also has wsel[4] set, so it went
                        // out at addr+4 and the 32-bit lane swap scrambled it (ACT InterruptsU-00:
                        // sd mtimecmp@0x20014000 -> AXI awaddr 0x20014004, low half dropped).
                        uc_addr_q    <= {mem_addr_mem[31:3], mem_wsel_mem[4] & ~mem_wsel_mem[0], 2'b00};
`else
                        uc_addr_q    <= {mem_addr_mem[31:3], mem_wsel_mem[4], 2'b00};
`endif
                        uc_wdata_q   <= mem_wdata_mem;
                        uc_wstrb_q   <= mem_wsel_mem;
                        uc_is_write_q <= 1'b1;
`ifdef UC_AXSIZE_REAL
                        uc_size_q    <= {1'b0, fun3_mem[1:0]}; // AUDIT-FIX MP4: real store size (writes still use WSTRB)
`endif
                        uc_awvalid_q <= 1'b1;
                        uc_wvalid_q  <= 1'b1;
                        uc_state_q   <= UC_AW_WAIT;
                    end
                end

                UC_AR_WAIT: begin
`ifdef UC_RSKID
                    // The R beat can arrive while we are still in UC_AR_WAIT
                    // (0-cycle AR->R latency / un-registered xbar R). Capture
                    // it from the skid the moment it is available, regardless of
                    // whether arready has been seen yet — the skid asserted
                    // rready across AR_WAIT so the beat was accepted, not lost.
                    if (uc_rskid_avail) begin
                        uc_rdata_q   <= uc_rskid_rdata;
                        uc_ack_q     <= 1'b1;
                        uc_error_q   <= uc_rskid_rerr;
                        uc_arvalid_q <= 1'b0;
                        uc_state_q   <= UC_IDLE;
                    end else if (uncached_axi_arready_i) begin
                        uc_arvalid_q <= 1'b0;
                        uc_state_q   <= UC_R_WAIT;
                    end
`else
                    if (uncached_axi_arready_i) begin
                        uc_arvalid_q <= 1'b0;
                        uc_state_q   <= UC_R_WAIT;
                    end
`endif
                end

                UC_R_WAIT: begin
`ifdef UC_RSKID
                    if (uc_rskid_avail) begin
                        uc_rdata_q <= uc_rskid_rdata;
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= uc_rskid_rerr;
                        uc_state_q <= UC_IDLE;
                    end
`else
                    if (uncached_axi_rvalid_i) begin
                        uc_rdata_q <= uncached_axi_rdata_i;
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= |uncached_axi_rresp_i;
                        uc_state_q <= UC_IDLE;
                    end
`endif
                end

                UC_AW_WAIT: begin
                    if (uncached_axi_awready_i) begin
                        uc_awvalid_q <= 1'b0;
                    end
                    if (uncached_axi_wready_i) begin
                        uc_wvalid_q <= 1'b0;
                    end
`ifdef UC_BSKID
                    // UC_BSKID: an early (0-cycle W->B) B beat can land in the skid
                    // while we are still in UC_AW_WAIT (the silicon store wedge). If
                    // AW & W are also done this cycle, complete right here so the
                    // beat is never stranded by the AW_WAIT->B_WAIT hop.
                    if (uc_bskid_avail &
                        (uncached_axi_awready_i | ~uc_awvalid_q) &
                        (uncached_axi_wready_i  | ~uc_wvalid_q)) begin
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= uc_bskid_berr;
                        uc_state_q <= UC_IDLE;
                    end else if ((uncached_axi_awready_i | ~uc_awvalid_q) &
                                 (uncached_axi_wready_i  | ~uc_wvalid_q)) begin
                        uc_state_q <= UC_B_WAIT;
                    end
`else
                    // Both AW and W accepted (could happen same or different cycles)
                    if ((uncached_axi_awready_i | ~uc_awvalid_q) &
                        (uncached_axi_wready_i  | ~uc_wvalid_q)) begin
                        uc_state_q <= UC_B_WAIT;
                    end
`endif
                end

                UC_B_WAIT: begin
`ifdef UC_BSKID
                    if (uc_bskid_avail) begin
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= uc_bskid_berr;
                        uc_state_q <= UC_IDLE;
                    end
`else
                    if (uncached_axi_bvalid_i) begin
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= |uncached_axi_bresp_i;
                        uc_state_q <= UC_IDLE;
                    end
`endif
                end

                default: uc_state_q <= UC_IDLE;
            endcase



`ifdef MMIO_HPTW_WDOG
            // UC watchdog timeout: force-complete the stuck transaction with an
            // ERROR. Assert uc_ack_q (releases uncached_stall so the MEM-stage
            // op can advance and take the access-fault) and abort the AXI
            // channels. uc_wdog_fault_q (latched separately above) drives the
            // load/store access-fault into the exception_encoder. Placed AFTER
            // the case so it overrides whatever the WAIT-state branch did this
            // cycle.
            if (uc_wdog_to_w) begin
                uc_ack_q     <= 1'b1;
                uc_error_q   <= 1'b1;
                uc_state_q   <= UC_IDLE;
                uc_awvalid_q <= 1'b0;
                uc_wvalid_q  <= 1'b0;
                uc_arvalid_q <= 1'b0;
            end
`endif

`ifdef UC_FLUSH_AXI_SAFE
            // AUDIT-FIX MP1: AXI4-safe flush. If a VALID is asserted but its READY has
            // not yet been seen this cycle, the beat is mid-handshake and MUST NOT be
            // dropped. In that case raise uc_flushed_q and let the case-logic above run
            // the transaction to completion on the bus; the data is discarded (acks are
            // suppressed below while uc_flushed_q is set). Only when nothing is
            // outstanding do we take the cheap abort-to-IDLE.
            // Outstanding = VALID still high after this cycle's case updates AND READY
            // not asserted this cycle (the case already deasserts a VALID whose READY
            // fired, so re-read the registers' just-computed intent via the raw inputs).
`ifdef UC_FLUSH_COMMITSTORE_FIX
            // UC_FLUSH_COMMITSTORE_FIX (2026-06-24, bug G13/F4): an in-flight UC
            // WRITE is ALWAYS a COMMITTED store — stores issue to the bus only from
            // store_unit's comm_q (sel_st_trans_o is gated on st_has_entry_i =
            // "committed_q not empty"; speculative stores sit in comp_q and never
            // drive the bus). The comm_q is NOT flushed on a pipeline flush (CLAUDE.md
            // Common Issue #9), so a committed store is OLDER than any flush_rst that
            // comes from a younger sfence.vma/fence.i. UC_FLUSH_AXI_SAFE was raising
            // uc_flushed_q on that committed store and suppressing its uc_ack_q, which
            // strands the comm_q entry — the store re-fires forever (livelock, PC
            // frozen). Fix: do NOT enter the flushed/discard path for a WRITE. We
            // still keep VALID(s) asserted (the case logic only deasserts a VALID once
            // its own READY fired), so the bus transaction runs to completion exactly
            // as UC_FLUSH_AXI_SAFE intends (this is what cures the PLIC read-wedge:
            // the orphaned W beat is no longer dropped) — but the completion ack is
            // allowed through so the committed store retires and comm_q drains. The
            // speculative-discard path below is preserved unchanged for READS, which
            // genuinely can be younger-than-flush (UC_SPEC_GUARD wrong-path reads).
            if (flush_rst & ~uc_is_write_q) begin
`else
            if (flush_rst) begin
`endif
                if ((uc_arvalid_q & ~uncached_axi_arready_i) |
                    (uc_awvalid_q & ~uncached_axi_awready_i) |
                    (uc_wvalid_q  & ~uncached_axi_wready_i)) begin
                    // Mid-handshake: keep VALID(s) asserted, finish the txn, drop result.
                    uc_flushed_q <= 1'b1;
                end else begin
                    // Nothing outstanding on Ax/W: safe to abort. If a read has been
                    // accepted (UC_R_WAIT) or a write is awaiting B (UC_B_WAIT), the
                    // slave still owes us an R/B beat — keep running to consume it but
                    // discard, so the bridge's resp accounting stays balanced.
                    if ((uc_state_q == UC_R_WAIT) | (uc_state_q == UC_B_WAIT)) begin
                        uc_flushed_q <= 1'b1;
                    end else begin
                        uc_state_q   <= UC_IDLE;
                        uc_awvalid_q <= 1'b0;
                        uc_wvalid_q  <= 1'b0;
                        uc_arvalid_q <= 1'b0;
                        uc_flushed_q <= 1'b0;
                    end
                end
            end
            // AUDIT-FIX MP1: while a flushed transaction is draining, suppress the
            // completion ack (the consuming instruction is gone — discard the data,
            // CVA6 ldbuf_flushed). uc_flushed_q clears once the txn reaches IDLE.
            if (uc_flushed_q) begin
                uc_ack_q   <= 1'b0;
                uc_error_q <= 1'b0;
                if (uc_state_q == UC_IDLE) uc_flushed_q <= 1'b0;
            end
`else
            // Flush: abort any pending uncached transaction
            if (flush_rst) begin
                uc_state_q   <= UC_IDLE;
                uc_awvalid_q <= 1'b0;
                uc_wvalid_q  <= 1'b0;
                uc_arvalid_q <= 1'b0;
            end
`endif
        end
    end

    // Uncached AXI output assignments
    assign uncached_axi_awvalid_o = uc_awvalid_q;
    assign uncached_axi_awaddr_o  = uc_addr_q;
    assign uncached_axi_awid_o    = 4'd1;           // Different ID from cache
    assign uncached_axi_awlen_o   = 8'd0;           // Single beat
    assign uncached_axi_awburst_o = 2'b00;          // FIXED
    assign uncached_axi_wvalid_o  = uc_wvalid_q;
    assign uncached_axi_wdata_o   = uc_wdata_q;
    assign uncached_axi_wstrb_o   = uc_wstrb_q;
    assign uncached_axi_wlast_o   = 1'b1;           // Single beat, always last
`ifdef UC_BSKID
    // UC_BSKID: assert BREADY across the whole write transaction (UC_AW_WAIT AND
    // UC_B_WAIT) whenever the 1-deep skid is empty, so a 0-cycle / skewed BVALID
    // from the un-registered xbar B channel is ALWAYS captured and never lost —
    // defeats the silicon uncached-MMIO-store wedge. Write-path twin of UC_RSKID.
    assign uncached_axi_bready_o  = uc_bskid_bready;
`else
    assign uncached_axi_bready_o  = 1'b1;           // Always ready
`endif
    assign uncached_axi_arvalid_o = uc_arvalid_q;
    assign uncached_axi_araddr_o  = uc_addr_q;
    assign uncached_axi_arid_o    = 4'd1;           // Different ID from cache
    assign uncached_axi_arlen_o   = 8'd0;           // Single beat
    assign uncached_axi_arburst_o = 2'b00;          // FIXED
`ifdef UC_AXSIZE_REAL
    // AUDIT-FIX MP4: present the real architectural access size on the uncached master.
    assign uncached_axi_arsize_o  = uc_size_q;
    assign uncached_axi_awsize_o  = uc_size_q;
`endif
    // hw068 LOAD fix: only assert RREADY while the UC FSM is actually waiting to
    // CAPTURE the R beat (UC_R_WAIT). The old `1'b1` (always-ready) let the bridge's
    // resp-FIFO pop the single-cycle RVALID before the FSM reached UC_R_WAIT (the
    // xbar does not register the R channel — CUT_ALL_AX cuts only AX — so AR->R
    // latency is variable on silicon), so uc_rdata_q never latched and the load fell
    // back to dcache_rdata_raw=0. Writes were immune (B carries no data). Sim-invisible
    // because the TB R-return timing is fixed/benign. Gating rready holds the beat in
    // the resp-FIFO (AXI: slave holds RVALID until RREADY) until the FSM captures it.
`ifdef UC_RSKID
    // UC_RSKID: assert RREADY across the whole read transaction (UC_AR_WAIT AND
    // UC_R_WAIT) whenever the 1-deep skid is empty, so a 0-cycle / single-cycle
    // / skewed RVALID from the un-registered xbar R channel is ALWAYS captured
    // into the skid and never lost — defeats the silicon S-mode PLIC read wedge.
    assign uncached_axi_rready_o  = uc_rskid_rready;
`else
    assign uncached_axi_rready_o  = (uc_state_q == UC_R_WAIT);
`endif

    // Uncached stall: pipeline must stall while uncached transaction is in progress
    // uncached_stall declared earlier (forward declaration before LSU instance)
`ifdef UC_SPEC_GUARD
    // AUDIT-FIX MP2: a non-idempotent uncached READ that is blocked from issuing
    // (speculative, not yet oldest) must STALL the pipeline so the load does not
    // complete with stale data — the UC FSM stays IDLE until the op becomes oldest,
    // then uc_spec_block drops and the read fires normally. Reuse uncached_stall so
    // mem_hold_i / atomic_unit_stall already hold the MEM stage. uc_done_q guards
    // against re-stalling an already-serviced op.
    wire uc_spec_pending_stall = uc_spec_block & core_mem_read & ~sel_hptw &
                                 ~DTLBMissM & ~is_dcacheable & ~uc_done_q;
    assign uncached_stall = ((uc_state_q != UC_IDLE) & ~uc_ack_q) | uc_spec_pending_stall;
`else
    assign uncached_stall = (uc_state_q != UC_IDLE) & ~uc_ack_q;
`endif

    // --------------------------------------------------------
    // Read Data Mux: select between D-cache and uncached path
    // --------------------------------------------------------
    assign mem_rdata_mem_cache = uc_ack_q ? uc_rdata_q : dcache_rdata_raw;

`ifdef TRACE_RTL
    //-----------------------------------------------------------------
    // TRACE_RTL (instrumentation, gated): Uncached MMIO FSM trace. Tag = UCFSM.
    // Prints uc_state_q transitions, the firing MMIO addr/direction, every
    // uncached AXI AR/R/AW/W/B handshake edge, uc_ack, and the "stuck in a WAIT
    // state" wedge (the silicon S-mode PLIC freeze: an uncached MMIO read whose
    // AR/R never completes so uc_state_q never returns to UC_IDLE). All with
    // $time. Macro-off folds away -> byte-identical.
    //-----------------------------------------------------------------
    function automatic [8*10-1:0] uc_sname;
        input uc_state_t s;
        case (s)
            UC_IDLE:    uc_sname = "UC_IDLE   ";
            UC_AR_WAIT: uc_sname = "UC_AR_WAIT";
            UC_R_WAIT:  uc_sname = "UC_R_WAIT ";
            UC_AW_WAIT: uc_sname = "UC_AW_WAIT";
            UC_W_WAIT:  uc_sname = "UC_W_WAIT ";
            UC_B_WAIT:  uc_sname = "UC_B_WAIT ";
            default:    uc_sname = "UC_UNKNWN ";
        endcase
    endfunction

    uc_state_t   trc_uc_state_q;
    logic [31:0] trc_uc_wait_cyc_q;
    logic        trc_uc_wedge_warned_q;

    always_ff @(posedge clk or negedge reset_n)
    if (!reset_n)
    begin
        trc_uc_state_q        <= UC_IDLE;
        trc_uc_wait_cyc_q     <= 32'd0;
        trc_uc_wedge_warned_q <= 1'b0;
    end
    else
    begin
        trc_uc_state_q <= uc_state_q;

        // FSM state edges.
        if (uc_state_q != trc_uc_state_q)
            $display("[%0t] UCFSM STATE %s -> %s  addr=%08h is_write=%0d uc_ack=%0d uncached_stall=%0d",
                     $time, uc_sname(trc_uc_state_q), uc_sname(uc_state_q),
                     uc_addr_q, uc_is_write_q, uc_ack_q, uncached_stall);

        // Fire out of IDLE: which MMIO access and direction.
        if (uc_fire_now)
            $display("[%0t] UCFSM FIRE rd_req=%0d wr_req=%0d mem_addr=%08h rob_id=%0d sel_hptw=%0d is_dcacheable=%0d",
                     $time, uncached_rd_req, uncached_wr_req, mem_addr_mem,
                     rob_id_mem, sel_hptw, is_dcacheable);

        // AR handshake (read address).
        if (uncached_axi_arvalid_o)
            $display("[%0t] UCFSM AR  arvalid=1 arready=%0d araddr=%08h arid=%0d",
                     $time, uncached_axi_arready_i, uncached_axi_araddr_o, uncached_axi_arid_o);
        // R beat (read data).
        if (uncached_axi_rvalid_i && uncached_axi_rready_o)
            $display("[%0t] UCFSM R   rvalid=1 rready=1 rdata=%016h rresp=%0d -> uc_ack=1",
                     $time, uncached_axi_rdata_i, uncached_axi_rresp_i);
        else if (uncached_axi_rvalid_i && !uncached_axi_rready_o)
            $display("[%0t] UCFSM R   rvalid=1 rready=0 (beat held, FSM not yet in UC_R_WAIT) state=%s",
                     $time, uc_sname(uc_state_q));
        // AW handshake (write address).
        if (uncached_axi_awvalid_o)
            $display("[%0t] UCFSM AW  awvalid=1 awready=%0d awaddr=%08h",
                     $time, uncached_axi_awready_i, uncached_axi_awaddr_o);
        // W beat (write data).
        if (uncached_axi_wvalid_o)
            $display("[%0t] UCFSM W   wvalid=1 wready=%0d wdata=%016h wstrb=%02h",
                     $time, uncached_axi_wready_i, uncached_axi_wdata_o, uncached_axi_wstrb_o);
        // B handshake (write response).
        if (uncached_axi_bvalid_i && uncached_axi_bready_o)
            $display("[%0t] UCFSM B   bvalid=1 bready=1 bresp=%0d -> uc_ack=1",
                     $time, uncached_axi_bresp_i);
        // ACK pulse (transaction complete).
        if (uc_ack_q)
            $display("[%0t] UCFSM ACK uc_ack_q=1 error=%0d rdata=%016h addr=%08h",
                     $time, uc_error_q, uc_rdata_q, uc_addr_q);

        //-----------------------------------------------------------------
        // WEDGE DETECTOR: the silicon symptom. The FSM left UC_IDLE for a WAIT
        // state but the AXI handshake it waits on never completes, so it never
        // returns to UC_IDLE and uncached_stall stays high -> core frozen.
        //-----------------------------------------------------------------
        if ((uc_state_q != UC_IDLE) & (uc_state_q == trc_uc_state_q) & ~uc_ack_q)
            trc_uc_wait_cyc_q <= trc_uc_wait_cyc_q + 32'd1;
        else
        begin
            trc_uc_wait_cyc_q     <= 32'd0;
            trc_uc_wedge_warned_q <= 1'b0;
        end

        if ((trc_uc_wait_cyc_q == 32'd2000) & ~trc_uc_wedge_warned_q)
        begin
            trc_uc_wedge_warned_q <= 1'b1;
            $display("[%0t] UCFSM *** WEDGE *** state=%s held %0d cycles, uncached MMIO addr=%08h is_write=%0d NEVER COMPLETED (AXI handshake ack never returned). arvalid=%0d arready=%0d rvalid=%0d awvalid=%0d wvalid=%0d bvalid=%0d",
                     $time, uc_sname(uc_state_q), trc_uc_wait_cyc_q, uc_addr_q, uc_is_write_q,
                     uncached_axi_arvalid_o, uncached_axi_arready_i, uncached_axi_rvalid_i,
                     uncached_axi_awvalid_o, uncached_axi_wvalid_o, uncached_axi_bvalid_i);
        end
    end
`endif


    // Track if the Core has a pending request in the cache
    logic core_req_pending;
    
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            core_req_pending <= 1'b0;
        end else begin
            // Set when Core sends a request (that wasn't gated!) and Cache accepts it
            if (!sel_hptw && (dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o)
                core_req_pending <= 1'b1;
            // Clear when ACK returns
            else if (dcache_ack_o)
                core_req_pending <= 1'b0;
        end
    end

    // HPTW Stall Logic
    // If dcache_ack_o is high, but it belongs to the Core (core_req_pending),
    // we must tell HPTW that the bus is STALLED (DCacheBusStallM = 1).
    // (declaration moved earlier; this is the driver)
    //
    // SILICON DEADLOCK FIX (2026-06-14): the core_req_pending mask must be
    // scoped to ~sel_hptw. When sel_hptw=1 the dcache input mux serves the
    // HPTW's PTE read (core requests are held off by mem_hold_i), so
    // dcache_ack_o belongs to the HPTW and must NOT be masked. A stale
    // core_req_pending (set by a preceding core store whose slow writeback
    // through the mig_clk CDC has not yet acked) was masking the HPTW's own
    // ack -> HPTW never captured the PTE, never re-issued, core_req_pending
    // never re-cleared -> permanent wedge on the `sd -> sfence.vma -> ld`
    // walk (Linux __set_fixmap). Invisible in sim: behavioral DDR acks the
    // store in ~2 cycles so the stale window is ~0.
    // SILICON ITLB-GARBAGE FIX (2026-06-14): track whether the HPTW's OWN PTE
    // read has been accepted by the cache before honoring dcache_ack_o for the
    // HPTW. The cache asserts inport_ack_o whenever it is in STATE_LOOKUP with
    // its REGISTERED request (inport_rd_m_q) hitting — that registered request
    // can belong to the PRECEDING walk/load. When an I-side walk starts back-to-
    // back after a D-side walk, the cache may still be presenting a STALE ack
    // (from the prior request) on the I-walk's very first L2_RD cycle. Without
    // gating, PRegEn fires on that stale ack and the HPTW PTEReg captures the
    // combinational read-data bus while it still reads 0 (Common Issue #6:
    // inport_data_rd_o is only valid on the cycle of the HPTW's own ack). The
    // walker then sees PTE=0 -> ~ValidNonLeafPTE -> short-circuits L1_ADR->LEAF
    // and installs a GARBAGE I-TLB entry (PPN=0), and the next fetch hits it and
    // wanders (the post-__set_fixmap silicon symptom). Fix: only treat
    // dcache_ack_o as the HPTW's read-complete once the HPTW's own read has been
    // accepted this walk. Accept+ack can coincide (single-cycle hit), so also
    // allow same-cycle accept. This is the I-side analogue of the D-side
    // core_req_pending guard above.
    logic hptw_rd_accepted_q;
    // VCS-parse: hptw_own_ack is used at the `else if` below but its `logic`
    // declaration lives inside the HPTW_NATIVE_ACK/elsif branch further down.
    // Hoist a single declaration here so VCS (use-before-decl strict) parses;
    // the per-branch declarations are demoted to plain `assign`s.
    logic hptw_own_ack;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            hptw_rd_accepted_q <= 1'b0;
        else if (!sel_hptw)
            hptw_rd_accepted_q <= 1'b0;                 // not walking: keep cleared
        // Acceptance of the HPTW's own read takes priority: if the cache accepts
        // the HPTW read this cycle, arm — even if a stale ack is also present.
`ifdef HPTWFIX
        // HPTWFIX (2026-06-16): the HPTW also issues a WRITE in UPDATE_PTE (the
        // A/D dirty-bit write-back, HPTWRW[0]=1 -> dcache_wr_gated=8'hFF). The
        // original arming condition only covered the HPTW's READ
        // (dcache_rd_gated), so during UPDATE_PTE hptw_rd_accepted_q never armed
        // -> hptw_own_ack stayed 0 -> hptw_bus_stall_input stuck high ->
        // UPDATE_PTE looped forever. This deadlocked any virtual STORE that
        // triggered a hardware Dirty-bit update (ENVCFG_ADUE=1), e.g. the Linux
        // _save_context `sd t3,224(sp)` after a faulting copy_from_kernel_nofault.
        // Arm on the HPTW's own read OR write acceptance.
        else if ((dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o)
`else
        else if (dcache_rd_gated && dcache_cpu_accept_o)
`endif
            hptw_rd_accepted_q <= 1'b1;                 // HPTW's read/write accepted by cache
        else if (hptw_own_ack)
            hptw_rd_accepted_q <= 1'b0;                 // HPTW's own access acked -> re-arm for next level
    end
    // The HPTW read is genuinely complete only when its own request was accepted
    // in a PRIOR cycle (hptw_rd_accepted_q) and the cache acks. This cache
    // registers the request on inport_accept_o and pulses inport_ack_o in the
    // following STATE_LOOKUP cycle, so the HPTW's own ack is always >=1 cycle
    // after its acceptance — a same-cycle accept+ack would be a STALE ack from
    // the prior request, which must be ignored.
    wire hptw_own_ack_live = dcache_ack_o & hptw_rd_accepted_q;

`ifdef HPTW_NATIVE_ACK
    // ============================================================
    // HPTW_NATIVE_ACK (2026-06-21): retire the six hand-rolled hptw_own_ack
    // reconstructions and consume the L2 cache's GENUINE per-request data-valid,
    // exactly as Wally (held-level DCacheStallM) / CVA6 (registered per-request
    // data_rvalid_q) do.  Spec: FIX_HPTW_NATIVE_ACK_DESIGN.md.
    //
    // The cache already exports a registered, data-aligned read response: under
    // LDRET_ACKLATCH, l2_cache_core_vipt latches data_rd_q (= inport_data_rd_o,
    // l2_cache_core_vipt.sv:1947,1962) and the read-ack ack_dly_q (= the read half
    // of inport_ack_o, :1956,2141) on the SAME edge from the same hit
    // (inport_ack_r & inport_rd_m_q, :1862). That pair is CVA6's
    // {data_rvalid_q, data_rdata_q}: one response per issued PTE read, data valid
    // on the valid cycle. dcache_ack_o (= inport_ack_o, :2748) is that valid;
    // ReadDataM (= mem_rdata_mem_cache <- dcache_rdata_raw <- inport_data_rd_o,
    // :2030/3328/2746) is that data. No arm-cone reconstruction is needed.
    //
    // The SINGLE flop pte_rvalid_q captures the cache's genuine read-valid INTO the
    // HPTW domain, qualified so it is OURS and not the entry-stale prior-level ack:
    //   * req_issued_q : per-RD-EPISODE request-issued flag. RESET to 0 at every
    //     RD entry (cleared whenever !hptw_rd_active, i.e. in every ADR/LEAF/IDLE
    //     cycle), SET only when the cache ACCEPTS our read during THIS L*_RD
    //     episode. Because it is force-cleared between levels it can NEVER carry a
    //     prior level's accept across the ADR->RD edge -> the lingering entry-ack is
    //     rejected (the 0x...40801 wrong-PTE class that trapped the latch fixes).
    //   * an ack is OURS iff issued in THIS RD: req_issued_q (accepted earlier this
    //     RD, the normal/+1 case) OR acc_this (accept firing THIS cycle, the silicon
    //     single-cycle L2-hit where accept and ack coincide on cycle 1).
    //   * pte_rvalid_q : registered genuine read-valid (== CVA6 data_rvalid_q),
    //     1-cycle pulse, ONLY ever inside an L*_RD state (cleared on leaving RD ->
    //     NO carry into ADR, the silicon-disproven TLB_REWALK_FIX hazard).
    //
    // hptw_own_ack is then simply pte_rvalid_q. DCacheBusStallM for the HPTW is
    // ~pte_rvalid_q (driven below at the shared hptw_bus_stall_input assign), and
    // ReadDataM is the cache's registered data, valid on exactly that cycle ->
    // PRegEn = HPTWRW[1] & ~DCacheBusStallM captures the CORRECT PTE. This is the
    // Wally/CVA6 contract: the walker consumes the PTE only on the registered valid.
    //
    // Robustness to the silicon ack-vs-arm SKEW (the root cause of all six failures):
    // pte_rvalid_q does NOT depend on the deep accept cone (hptw_rd_accepted_q) for
    // the catch. It keys off (a) req_issued_q, a SHALLOW per-RD flag set the cycle
    // AFTER our own accept, stable for the rest of the RD state, and (b) acc_this,
    // the raw same-cycle accept for the single-cycle-hit case. A +1-skewed ack
    // therefore always lands while req_issued_q is already set (>=2nd RD cycle) or
    // while acc_this is true (cycle-1 hit) -> caught every time, on every walk depth
    // (4KB L0-leaf, 2MB L1-leaf megapage, any L2 leaf), and on warm-hit AND cold-miss
    // (cold-miss simply returns the ack many cycles into the RD state, where
    // req_issued_q is long set). No sticky replay, no early stale capture, no hang.
    //
    // INERT in zero-delay sim: pte_rvalid_q pulses the same cycle the bare-AND
    // hptw_own_ack_live would have on the real +1 cache (req_issued_q set,
    // dcache_ack_o pulses); it clears entering ADR. Macro-off path is byte-identical
    // (everything here is `ifdef-gated; the `else below is the unchanged bare-AND).
    // logic hptw_own_ack;  (hoisted above for VCS use-before-decl)
    logic rd_active_q;
    logic req_issued_q;
    logic req_issued_d_q;       // req_issued_q delayed one cycle (accepted >=2 cyc ago)
    logic pte_rvalid_q;
    wire  hptw_rd_active = (dcache_rd_gated || |dcache_wr_gated) && sel_hptw;
    // the cache is ACCEPTING our own L*_RD read/write THIS cycle (raw accept).
    wire  acc_this       = (dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o;
    // OUR read issued in THIS RD episode. NOTE: deliberately does NOT include
    // acc_this (the same-cycle raw accept). Under the production LDRET_ACKLATCH
    // cache the EXTERNAL inport_ack_o is the +1 registered ack_dly_q, so a read
    // accepted at cycle N is acked at N+1 — by which time req_issued_q is already
    // set. A same-cycle accept+ack is therefore ALWAYS the STALE prior-level ack
    // (l2_cache_core_vipt.sv LDRET_ACKLATCH note), never THIS level's data. ORing
    // acc_this in let that stale ack fire pte_rvalid early -> the walker captured
    // the L2/L1 POINTER PTE (0x...40801) as the L0 leaf -> wrong-PTE on every warm
    // walk (tb_hptw_walk_cache: native+acc_this FAILS 24/24 with 0x40801; native
    // WITHOUT acc_this PASSES 24/24 across noskew/+SILACK/+SILACK2/+SILSKEW).
    // VERIFIED 2026-06-21, FIX_HPTW_NATIVE_ACK acc_this-removal.
    //
    // ── HPTW_NATIVE_ACK MEGAPAGE/GIGAPAGE LEAF-CAPTURE FIX (2026-06-22) ──────────
    // SILICON GROUND TRUTH (on-chip DM page-table walk): on a 2-level MEGAPAGE walk
    // (leaf at L1) the +1-skewed cache ack net made the PRIOR level's lingering
    // entry-ack (the L2 POINTER, W=0) land on the SECOND L*_RD cycle — by which time
    // req_issued_q is ALREADY set — so the single-qualifier pte_rvalid_d fired one
    // read EARLY and the walker captured the L2 POINTER as the leaf. The page was
    // a fully writable+dirty 2MB megapage, yet every store to it raised a SPURIOUS
    // store-page-fault (scause=15, W=0 in the captured pointer) -> _save_context
    // double-fault loop -> silent hang (new_slab / trace_event_init). The old HPTW
    // (HPTW_NATIVE_ACK OFF) handled megapages; the prior 4K stress (3-level) never
    // exercised the L1/L2 LEAF-CAPTURE timing, so this slipped through.
    //
    // ROOT CAUSE: req_issued_q alone ("accepted on an EARLIER cycle of this RD")
    // ASSUMES the entry-stale prior-level ack only ever lands on RD cyc1 (before
    // req_issued_q sets). True in zero-delay sim, FALSE on silicon, where the
    // registered ack net is skewed +1 vs the FSM and the stale ack can land on
    // cyc2 (req_issued_q already 1). That assumption is independent of walk depth,
    // but it only mis-captures when the leaf is detected at a SHALLOWER level (mega/
    // giga) — for a full 3-level walk the early-captured "stale" happens to be the
    // correct prior pointer at L0 entry, so 4K masked the bug.
    //
    // FIX: honor the ack only once our read has been accepted for >=2 cycles
    // (req_issued_q AND req_issued_d_q). Under LDRET_ACKLATCH our OWN read's genuine
    // external ack is structurally >=2 cycles after accept (accept@A -> M-stage
    // register@A+1 -> registered ack_dly_q/data_rd_q@A+2), so this never rejects a
    // real own-ack at ANY walk depth, while it rejects the entry-stale prior-level
    // ack whether it lands on RD cyc1 (A) OR — under the silicon skew — RD cyc2
    // (A+1). Skew-proof, depth-independent. INERT in zero-delay sim (the real ack
    // still arrives at A+2 where both flags are set); macro-off byte-identical.
`ifdef HPTW_NATIVE_INTACK
    // ── HPTW_NATIVE_INTACK (2026-06-22): data-coupled internal-ack own-ack ──────────
    // SUPERSEDES the req_issued_d_q "accepted >=2 cycles ago" cycle-count gate above.
    // ROOT CAUSE of the megapage spurious store-page-fault (SILICON_STOREFAULT_REPRO_
    // 2026_06_22): the req_issued_d_q gate is a CYCLE-COUNT heuristic keyed off the
    // EXTERNAL ack net dcache_ack_o (= inport_ack_o), which on silicon can skew an
    // unbounded number of cycles relative to the registered return data data_rd_q on a
    // COLD multi-level walk. A lingering ack from the PRIOR level then passes the gate
    // (req_issued_q && req_issued_d_q both set) while data_rd_q still holds the stale
    // upper-level PTE -> the walker latches the L2 POINTER (W=0) as the leaf -> spurious
    // store-page-fault. The repro proves the heuristic fails at ack-skew >= the glue's
    // tolerated cycle count (NOFIX 0, +req_d 1, full stack 2); silicon exceeds it.
    //
    // FIX: derive own-ack from the cache's DATA-COUPLED INTERNAL ack dcache_int_ack_o
    // (= inport_ack_r, l2_cache_core_vipt.sv ~1862). inport_ack_r is the combinational
    // LOOKUP-hit ack that is high in the SAME cycle data_rd_q latches the selected
    // doubleword (the data_rd_q <= data_r assignment is keyed on inport_ack_r,
    // l2_cache_core_vipt.sv ~1947). Registering it ONE cycle (ia_pte_rvalid_q below)
    // makes the own-ack pulse coincide EXACTLY with data_rd_q (= inport_data_rd_o =
    // ReadDataM), so the HPTW consumes the PTE ONLY when THIS read's data is genuinely
    // valid — at any walk depth and any ack-net skew. No cycle-count threshold to
    // defeat. Qualified by the same per-RD-episode req_issued_q (re-armed fresh per
    // level via the !hptw_rd_active clear, NO carry across levels) so it is unambiguously
    // OUR read's ack. Proven immune at SKEW 0..5 in tb_silicon_storefault. INERT in
    // zero-delay sim (inport_ack_r == inport_ack_o same-cycle); macro-off byte-identical.
    wire  ia_int_ack   = dcache_int_ack_o;
    wire  ia_valid_d   = ia_int_ack && req_issued_q && hptw_rd_active;
    // VCS-parse: the `ifndef SYNTHESIS sim-only assertion block at ~4291 references
    // req_issued_eff, which only exists in the `else (non-INTACK) branch. Declare an
    // equivalent here (INTACK uses no req_issued_d_q cycle gate) so VCS elaborates the
    // assertion. Sim-only; never reaches synthesis (SYNTHESIS defined in Vivado).
    wire  req_issued_eff = req_issued_q && hptw_rd_active;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rd_active_q    <= 1'b0;
            req_issued_q   <= 1'b0;
            req_issued_d_q <= 1'b0;
            pte_rvalid_q   <= 1'b0;
        end else begin
            rd_active_q <= hptw_rd_active;
            if (!hptw_rd_active) begin
                req_issued_q   <= 1'b0;   // left RD: re-arm fresh per level (NO carry)
                req_issued_d_q <= 1'b0;   // unused under INTACK; kept reset for parity
                pte_rvalid_q   <= 1'b0;   // clear: valid is RD-state only
            end else begin
                if (acc_this) req_issued_q <= 1'b1;   // our read accepted this RD
                req_issued_d_q <= req_issued_q;       // unused under INTACK (no cycle gate)
                pte_rvalid_q   <= ia_valid_d;         // registered data-coupled valid
            end
        end
    end
    assign hptw_own_ack = pte_rvalid_q;
`else
    wire  req_issued_eff = req_issued_q && req_issued_d_q && hptw_rd_active;
    // the cache's genuine read-valid for OUR outstanding read this RD.
    wire  pte_rvalid_d   = dcache_ack_o && req_issued_eff;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rd_active_q    <= 1'b0;
            req_issued_q   <= 1'b0;
            req_issued_d_q <= 1'b0;
            pte_rvalid_q   <= 1'b0;
        end else begin
            rd_active_q <= hptw_rd_active;
            if (!hptw_rd_active) begin
                req_issued_q   <= 1'b0;   // left RD: re-arm fresh per level (NO carry)
                req_issued_d_q <= 1'b0;
                pte_rvalid_q   <= 1'b0;   // clear: valid is RD-state only
            end else begin
                if (acc_this) req_issued_q <= 1'b1;   // our read accepted this RD
                req_issued_d_q <= req_issued_q;       // accepted >=2 cycles ago
                pte_rvalid_q   <= pte_rvalid_d;       // registered per-request valid
            end
        end
    end
    assign hptw_own_ack = pte_rvalid_q;
`endif
`elsif TLB_REWALK_FIX
    // ============================================================
    // TLB_REWALK_FIX (HPTW_REWALK_LATCH, 2026-06-17): silicon create_linear_mapping
    // re-walk HANG. The walker leaves an L*_RD state only when DCacheBusStallM goes
    // low (hptw.sv:306/312/318/324), i.e. when hptw_own_ack pulses. hptw_own_ack is
    // a ONE-CYCLE COMBINATIONAL AND of two signals from INDEPENDENT flops that
    // share no handshake:
    //   * dcache_ack_o  : the L2 cache's registered ack. Under LDRET_ACKLATCH this
    //                     is ack_dly_q (l2_cache_core_vipt.sv:1559), clock-to-Q on
    //                     a short net.
    //   * hptw_rd_accepted_q : the arm flop here, SET by a DEEP combinational cone
    //                     (dcache_rd_gated / dcache_wr_gated -> the b2b accept logic
    //                     -> this flop's D-input).
    // In zero-delay sim the two flops update on the same edge so the coincidence is
    // guaranteed (the megapage TLB-flush test and tb_hptw_megapage both PASS). On
    // SILICON the deep arm cone settles a cycle LATER than the registered ack net;
    // the +1-shifted ack pulse can land while the arm flop still reads 0, then the
    // arm reads 1 the cycle the (single-cycle) ack pulse is already gone. The AND
    // never fires, DCacheBusStallM stays HIGH, and the walker is pinned in L*_RD
    // FOREVER — no retire, no fault, >80M cyc (the Linux create_linear_mapping_page_
    // table / __set_fixmap wedge: [sd PTE -> sfence.vma -> load fresh VA -> walk]).
    //
    // Fix: make the walker's level advance robust to a skewed/late ack by latching
    // the ack edge against the WALKER'S OWN read/write indication
    // (dcache_rd_gated/dcache_wr_gated, gated by sel_hptw) — a signal that is STABLE
    // for the whole L*_RD state, not the timing-sensitive arm flop. The latch:
    //   set   : dcache_ack_o pulses while the HPTW is driving its own outstanding
    //           read/write (rd_seen_accept qualifies it as OURS, not a stale ack)
    //   hold  : sticky until the walker advances (own_ack consumed)
    //   clear : on !sel_hptw (walk done -> IDLE)
    // The walker advances on (live coincidence OR latched). rd_seen_accept gates the
    // capture to our request so a stale ack from a prior load/level cannot set it.
    // INERT in zero-delay sim: the latch sets the SAME cycle the live AND would have
    // fired and clears before the next L*_RD, so behaviour is identical; the macro-
    // off path is byte-identical (the latch + qualifier + OR are `ifdef-gated).
    // Module repro: tb/tb_hptw_flush_rewalk.sv + run_hptw_flush_matrix.sh — the
    // +SILACK column HANGS macro-off and PASSES macro-on; ideal/prod-cache columns
    // PASS in both. Enable for silicon bitstreams.
    // logic hptw_own_ack;  (hoisted above for VCS use-before-decl; driven below)
    logic own_ack_latch_q;
    // rd_seen_accept: this level's HPTW read/write has been accepted at any point
    // (arm flop currently set, OR accept fires this cycle for our own request).
    wire  rd_seen_accept = hptw_rd_accepted_q |
                           ((dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o);
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            own_ack_latch_q <= 1'b0;
        else if (!sel_hptw)
            own_ack_latch_q <= 1'b0;                          // walk done: clear
        else if (dcache_ack_o & (dcache_rd_gated || |dcache_wr_gated) & rd_seen_accept)
            own_ack_latch_q <= 1'b1;                          // capture our ack edge (sticky)
        else if (hptw_own_ack)
            own_ack_latch_q <= 1'b0;                          // walker advanced this level
    end
    assign hptw_own_ack = hptw_own_ack_live | own_ack_latch_q;
`elsif HPTW_ACKWIDE_FIX
    // ============================================================
    // HPTW_ACKWIDE_FIX (2026-06-17): the CORRECT, megapage-safe replacement for the
    // discarded TLB_REWALK_FIX sticky own_ack latch.
    //
    // SAME root cause as TLB_REWALK_FIX: the walker leaves an L*_RD state only when
    // DCacheBusStallM drops (hptw.sv:306/312/318/324), gated by
    //   hptw_own_ack = dcache_ack_o & hptw_rd_accepted_q
    // a ONE-CYCLE combinational AND of two independent flops:
    //   * dcache_ack_o      : the L2 registered ack (short net; +1 under LDRET_ACKLATCH)
    //   * hptw_rd_accepted_q : the arm flop, set through a DEEP accept cone.
    // On silicon the registered ack net beats the deep arm cone by a cycle, the AND
    // never coincides, and the walker is pinned in L*_RD forever (the Linux
    // create_linear_mapping_page_table / __set_fixmap wedge).
    //
    // WHY NOT THE STICKY LATCH (TLB_REWALK_FIX): that latch's set branch has priority
    // over its clear, so a legitimately-set latch carries hptw_own_ack=1 for ONE extra
    // cycle INTO the following L*_ADR state. In the isolated HPTW that carry is
    // harmless (PRegEn is HPTWRW[1]-gated off in ADR). But it asserts ~DCacheBusStallM
    // during ADR on the design's longest combinational cone (LSU->HPTW->TLB->PMP->ROB)
    // and was DISPROVEN ON SILICON: a bitstream differing from baseline by ONLY
    // +TLB_REWALK_FIX deterministically traps in early boot (scause=6,
    // stval=0x8000000000081205, banner-only) on BOTH chips. So we DO NOT carry into
    // ADR.
    //
    // THE FIX: capture the ack edge in a SMALL flop (ack_seen_q) that is force-cleared
    // the cycle the walker leaves the read state (hptw_rd low). The walker advances on
    //   hptw_own_ack = own_rd_ack | (ack_seen_q & hptw_rd)
    // BOTH terms are gated by hptw_rd, so hptw_own_ack can ONLY be high INSIDE an
    // L*_RD state — it can NEVER assert during an L*_ADR/LEAF/IDLE state, so it cannot
    // perturb the ADR->RD/LEAF transition or capture a wrong-level PTE. This holds for
    // ALL walk depths: 4KB (L0 leaf), 2MB megapage (L1 leaf), and any L2 leaf.
    //
    //   own_rd_ack: the cache acks this cycle AND it is OUR read (in our RD state,
    //               and the read was accepted at any point — armed, outstanding, or
    //               the accept is firing THIS cycle, which is the +SILACK skew case
    //               where the registered ack beats the arm flop). A stale ack with no
    //               accept/arm/outstanding is rejected, so a foreign/prior-level ack
    //               cannot advance the walker early.
    //   ack_seen_q: latches own_rd_ack so the LIVE advance is robust to a 1-cycle
    //               skew, but is cleared the instant hptw_rd drops -> NO carry.
    //
    // INERT in zero-delay sim: own_rd_ack fires the same cycle the original live AND
    // would have fired (hptw_rd_accepted_q is set, dcache_ack_o pulses), so the walker
    // advances on exactly that edge; ack_seen_q clears entering ADR. Macro-off path is
    // byte-identical (everything here is `ifdef-gated).
    // Faithful megapage repro: tb/tb_hptw_megapage_skew.sv + run_hptw_megapage_skew.sh
    // (NOFIX +SILACK = HANG; HPTW_ACKWIDE_FIX +SILACK = PASS with the CORRECT megapage
    // leaf, PageType=01, 2 own-acks, L0_RD never entered). The 4KB scrutiny
    // (tb_hptw_rewscrut.sv) and the flush matrix (tb_hptw_flush_rewalk.sv) also PASS.
    // logic hptw_own_ack;  (hoisted above for VCS use-before-decl)
    logic ack_seen_q;
    // own_rd_ack: the ack belongs to OUR read this cycle. Qualified by being in our RD
    // state (dcache_rd_gated under sel_hptw) AND the read accepted at any point: armed
    // (hptw_rd_accepted_q), outstanding (the accept-handshake; we re-derive it from the
    // arm flop's set condition), OR the accept firing THIS cycle (the +SILACK case).
    wire hptw_acc_this = (dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o;
    wire own_rd_ack    = dcache_ack_o & (dcache_rd_gated || |dcache_wr_gated)
                         & (hptw_rd_accepted_q | hptw_acc_this);
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                              ack_seen_q <= 1'b0;
        else if (!(dcache_rd_gated || |dcache_wr_gated) || !sel_hptw)
                                                   ack_seen_q <= 1'b0;  // left RD state: clear (NO carry)
        else if (own_rd_ack)                       ack_seen_q <= 1'b1;  // our ack observed in this RD
        else if (hptw_own_ack)                     ack_seen_q <= 1'b0;
    end
    // advance only INSIDE an L*_RD state (both terms gated by dcache_rd_gated/wr_gated)
    assign hptw_own_ack = own_rd_ack
                          | (ack_seen_q & (dcache_rd_gated || |dcache_wr_gated) & sel_hptw);
`elsif HPTW_HELDLVL_FIX
    // ============================================================
    // HPTW_HELDLVL_FIX (2026-06-17): present the unmodified bare-AND Wally HPTW a
    // TRUE HELD DCacheBusStallM level with STABLE ReadDataM, instead of patching
    // the HPTW with an ack-capture latch. This SUPERSEDES both TLB_REWALK_FIX and
    // HPTW_ACKWIDE_FIX, which were DISPROVEN: a faithful real-L2 cold-miss walk
    // (tb/tb_hptw_walk_cache.sv, run_hptw_walk_cache.sh) shows BOTH of them capture
    // the WRONG (L0-pointer) PTE 0x...40801 as the LEAF, even in zero-delay sim,
    // while the bare-AND captures the correct leaf. Under the silicon arm-cone-late
    // skew (+SILSKEW) the bare-AND ALSO corrupts (0x40801) — the original blocker —
    // and ONLY this held-level fix is correct in BOTH columns.
    //
    // ROOT CAUSE (cycle-precise, tb_hptw_walk_cache +DENSE):
    //   On a COLD-miss walk the cache returns each level's PTE several cycles after
    //   the level read is issued (LOOKUP->REFILL->READ->LOOKUP). The bare-AND
    //   `hptw_own_ack = dcache_ack_o & hptw_rd_accepted_q` happens to fire DURING the
    //   L*_ADR state (the prior level's late data-ack coincides with the arm flop
    //   still set), which CLEARS hptw_rd_accepted_q (its clear is `else if
    //   (hptw_own_ack)`), so at the next L*_RD's FIRST cycle the arm flop reads 0 and
    //   the lingering STALE entry-ack is correctly rejected. The walker then waits to
    //   the cycle the cache returns THIS level's data (ReadDataM valid+stable) and
    //   captures the correct PTE. The TLB_REWALK_FIX/HPTW_ACKWIDE_FIX patches GATE
    //   hptw_own_ack to fire only inside L*_RD (both terms &dcache_rd_gated), which
    //   SUPPRESSES that ADR-cycle clear; the arm flop stays set into L*_RD, the stale
    //   entry-ack fires hptw_own_ack ONE CYCLE EARLY, PRegEn (hptw.sv:166) captures
    //   the STALE ReadDataM (still the prior level's row) -> wrong-level PTE -> bad
    //   TLB entry -> garbage translation -> scause=6 store-addr-misaligned early trap.
    //
    // THE FIX (Wally's contract, no HPTW change): make hptw_bus_stall_input a held
    // level that drops EXACTLY when the cache returns THIS level's data:
    //   * hptw_rd_active : we are presenting our own L*_RD read/write this cycle.
    //   * rd_outstanding_q : our CURRENT-LEVEL read has been accepted and is awaiting
    //       data. Re-armed FRESH every level: CLEARED whenever !hptw_rd_active (ADR/
    //       LEAF/IDLE), so it is 0 at each level's entry cycle and the stale entry-ack
    //       is rejected (the live ack ANDs with rd_outstanding_q=0). SET the cycle
    //       AFTER our read is accepted, so it is 1 only from the 2nd read cycle on,
    //       by which time the stale entry-ack is gone and only THIS level's data-ack
    //       remains. CLEARED again on hptw_own_ack (level done).
    //   * hptw_own_ack = live cache ack AND rd_outstanding_q AND in our RD state.
    // ReadDataM is the cache's registered hit data (LDRET_ACKLATCH data_rd_q), stable
    // on the ack cycle. Net: DCacheBusStallM HIGH from level entry until valid stable
    // PTE, then LOW one cycle — Wally's held-level DCacheStallM behaviour, satisfied
    // by the unmodified PRegEn = HPTWRW[1] & ~DCacheBusStallM walker. No sticky latch,
    // no ADR carry, no early stale-ack capture. INERT/byte-identical macro-off.
    // logic hptw_own_ack;  (hoisted above for VCS use-before-decl)
    logic rd_outstanding_q;
    wire  hptw_rd_active = (dcache_rd_gated || |dcache_wr_gated) && sel_hptw;
    wire  own_accept_hl  = hptw_rd_active && dcache_cpu_accept_o;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)             rd_outstanding_q <= 1'b0;
        else if (!hptw_rd_active) rd_outstanding_q <= 1'b0;   // ADR/LEAF/IDLE: re-arm fresh
        else if (hptw_own_ack)    rd_outstanding_q <= 1'b0;   // this level completed
        else if (own_accept_hl)   rd_outstanding_q <= 1'b1;   // our read accepted -> outstanding
    end
    assign hptw_own_ack = dcache_ack_o & rd_outstanding_q & hptw_rd_active;
`elsif HPTW_FSMEDGE_FIX
    // ============================================================
    // HPTW_FSMEDGE_FIX (2026-06-17): the fix that satisfies ALL FOUR silicon
    // datapoints simultaneously — the one neither the ack-capture family
    // (TLB_REWALK_FIX/HPTW_ACKWIDE_FIX) nor HPTW_HELDLVL_FIX could.
    //
    // GROUND-TRUTH cache ack timing (re-traced this session, real l2_cache_core_vipt
    // in tb_hptw_walk_cache, both warm-HIT and cold-MISS, +DENSE):
    //   * Under LDRET_ACKLATCH the cache's external ack is the +1-registered
    //     ack_dly_q (l2_cache_core_vipt.sv:1559) — it is therefore ALWAYS at least
    //     ONE cycle after the read is accepted/presented. So THIS level's real data
    //     ack can NEVER land on the FIRST cycle of an L*_RD state.
    //   * The ONLY ack present on the first L*_RD cycle is the STALE entry-ack: the
    //     PRIOR level's lingering ack_dly_q (warm hit: stale at RD cyc1, real at RD
    //     cyc3; cold miss: no ack at all on cyc1, real ack many cycles later after
    //     LOOKUP->REFILL->READ->LOOKUP). Verified: there is ALWAYS >=1 clean cycle
    //     between RD-entry and this level's real ack, for BOTH hits and misses, and
    //     this level's ack is ALWAYS strictly later than RD-entry.
    //
    // THE TENSION the other fixes hit:
    //   * bare-AND / HPTW_HELDLVL_FIX gate hptw_own_ack on an ACCEPT-derived flop
    //     (hptw_rd_accepted_q / rd_outstanding_q). On silicon the deep accept cone
    //     settles a cycle LATE vs the registered ack net, so on the single-cycle ack
    //     the flop still reads 0 -> the AND misses it -> the walker HANGS in L*_RD
    //     (the create_linear_mapping wedge; datapoints 1+2).
    //   * TLB_REWALK_FIX / HPTW_ACKWIDE_FIX latch the ack robustly (survive the skew)
    //     but qualify it with the LIVE COMBINATIONAL accept, which is ALSO asserted
    //     on the first RD cycle when the stale entry-ack is present -> they CAPTURE
    //     the stale entry-ack one cycle early -> wrong-level PTE (0x...40801) ->
    //     scause=6 early-boot trap (datapoint 3, the cold/warm walk_cache BADPTE).
    //
    // THE FIX: catch THIS level's ack with a sticky latch (robust to a single-cycle
    // pulse AND to the accept-cone skew, like the ack-capture fixes) BUT gate the
    // latch's SET on a CLEAN HPTW-FSM-DOMAIN signal — the read state must NOT be on
    // its FIRST cycle (the ADR->RD edge) — so the stale entry-ack (which is ONLY
    // ever on the first RD cycle) is rejected, while this level's real ack (always
    // >=2nd RD cycle) is caught. NO dependence on the skewed accept cone for the
    // catch. The latch is force-cleared the instant the read state drops (entering
    // ADR/LEAF/IDLE) so there is NO carry into ADR (the silicon-disproven
    // TLB_REWALK_FIX hazard). hptw_own_ack can ONLY assert INSIDE an L*_RD state.
    //
    //   hptw_rd_active : we are presenting our own L*_RD read/write this cycle
    //                    (derived from WalkerState via dcache_rd_gated/wr_gated &
    //                    sel_hptw — a clean FSM signal, NOT the accept cone).
    //   rd_first_cycle : the FIRST cycle of this L*_RD state (the ADR->RD edge),
    //                    rd_active rising. The stale entry-ack lives here and ONLY
    //                    here; mask it.
    //   own_ack_qual   : the cache acks while we are in our read state, PAST the
    //                    first cycle -> it is THIS level's real data ack.
    //   ack_caught_q   : sticky latch of own_ack_qual, cleared on leaving RD (no
    //                    carry) -> robust to the single-cycle pulse + skew.
    // INERT in zero-delay sim with the real +1 cache: own_ack_qual fires the same
    // cycle the bare-AND would on the real ack (RD cyc>=2), the latch clears entering
    // ADR. Macro-off path is byte-identical.
    // logic hptw_own_ack;  (hoisted above for VCS use-before-decl)
    logic rd_active_q;
    logic ack_caught_q;
    wire  hptw_rd_active  = (dcache_rd_gated || |dcache_wr_gated) && sel_hptw;
    wire  rd_first_cycle  = hptw_rd_active && !rd_active_q;
    // this level's real ack: cache acks, we are in our read state, and NOT on the
    // first RD cycle (where only the stale prior-level ack can be present).
    wire  own_ack_qual    = dcache_ack_o && hptw_rd_active && !rd_first_cycle;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rd_active_q  <= 1'b0;
            ack_caught_q <= 1'b0;
        end else begin
            rd_active_q <= hptw_rd_active;
            if (!hptw_rd_active)        ack_caught_q <= 1'b0;  // left RD: clear (NO carry)
            else if (own_ack_qual)      ack_caught_q <= 1'b1;  // caught this level's ack (sticky)
            else if (hptw_own_ack)      ack_caught_q <= 1'b0;  // walker advanced
        end
    end
    // advance only INSIDE an L*_RD state; live qualified ack OR the sticky latch.
    assign hptw_own_ack = own_ack_qual | (ack_caught_q && hptw_rd_active);
`elsif HPTW_FIRSTACK_FIX
    // ============================================================
    // HPTW_FIRSTACK_FIX (2026-06-18): the fix for the silicon create_linear wedge
    // that HPTW_FSMEDGE_FIX cannot satisfy. ROOT CAUSE (proven on silicon ILA,
    // silicon_tests/core_wedge.csv, and reproduced in sim — tb_hptw_megapage_skew
    // +SILACK): FSMEDGE masks the level-advance ack on the FIRST cycle of an L*_RD
    // (own_ack_qual = dcache_ack_o && hptw_rd_active && !rd_first_cycle). That mask
    // rests on the assumption (data_path.sv:2925-2934) that this level's real data
    // ack can NEVER land on the first L*_RD cycle. On SILICON the single-beat PTE
    // read / fast L2 hit returns dcache_ack on cycle 1 (rd_first_cycle=1) ->
    // own_ack_qual=0 -> ack_caught_q never sets -> sel_hptw drops on the next
    // accept -> hptw_rd_active=0 -> hptw_own_ack=0 FOREVER -> bus_stall stuck ->
    // walker pinned in L*_RD -> fetch frozen -> core wedged, D-outport idle.
    //
    // THE DISCRIMINATOR (real first-cycle ack vs stale prior-level ack):
    //   The stale ack the FSMEDGE first-cycle mask was protecting against is the
    //   PRIOR level's lingering ack present on THIS level's RD-entry cycle (the
    //   cold-walk L0_RD-entry stale ack that captures the wrong 0x...40801 PTE and
    //   produces the scause=6 early-boot trap that killed TLB_REWALK_FIX /
    //   HPTW_ACKWIDE_FIX — tb_hptw_walk_cache walks 1+). The defect in those two
    //   fixes is that they qualified the ack with hptw_rd_accepted_q, which can be
    //   CARRIED-SET from the PRIOR level (re-armed in the intervening L*_ADR cycle)
    //   -> the lingering ack is mis-caught.
    //
    //   The correct "this read's ack" qualifier is a PER-RD-EPISODE request-issued
    //   flag (req_issued_q) that is RESET to 0 at EVERY RD entry (cleared whenever
    //   !hptw_rd_active, i.e. in every ADR/LEAF/IDLE cycle) and SET only when the
    //   cache ACCEPTS OUR read during THIS L*_RD episode (hptw_acc_this). Because it
    //   is force-cleared between levels it CANNOT carry a stale arm across the
    //   ADR->RD edge. An ack is OURS iff our read was issued/accepted in THIS RD
    //   episode: req_issued_q (accepted on an earlier cycle of this RD) OR
    //   hptw_acc_this (accept firing THIS cycle — the silicon cycle-1 hit, where the
    //   cache accepts and acks our single-beat read on the same cycle). This catches
    //   the cycle-1 ack (which FSMEDGE masks) WHILE rejecting the prior-level stale
    //   ack (whose qualifier in those configs was the carried arm flop, not a
    //   fresh-this-RD accept).
    //
    //   ack_caught_q: sticky latch of own_ack_qual, cleared on leaving RD (NO carry
    //   into ADR -> never perturbs the ADR->RD/LEAF transition, the silicon-disproven
    //   TLB_REWALK_FIX hazard) -> robust to the single-cycle ack pulse AND to the
    //   deep accept-cone skew. hptw_own_ack can ONLY assert INSIDE an L*_RD state.
    //
    // INERT in zero-delay sim with the real +1 cache: own_ack_qual fires the same
    // cycle the bare-AND / FSMEDGE would on a >=2nd-cycle ack (req_issued_q is set by
    // then); the latch clears entering ADR. Macro-off path is byte-identical
    // (everything here is `ifdef-gated).
    // Directed repro: tb_hptw_firstack.sv + run_hptw_firstack.sh (the cycle-1-ack
    // pin) plus tb_hptw_megapage_skew (+SILACK) and tb_hptw_walk_cache (warm-hit
    // stale-ack rejection) all PASS macro-on.
    // logic hptw_own_ack;  (hoisted above for VCS use-before-decl)
    logic rd_active_q;
    logic req_issued_q;
    logic ack_caught_q;
    wire  hptw_rd_active  = (dcache_rd_gated || |dcache_wr_gated) && sel_hptw;
    // the cache is ACCEPTING our own L*_RD read/write THIS cycle (RAW accept, no arm
    // gate). This sets the per-RD request-issued flag below.
    wire  hptw_acc_raw    = (dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o;
    // TWO qualifiers for "this read's real ack", differing only by WHEN the accept
    // happened relative to the ack:
    //   (a) NORMAL / +1 ack: our read was accepted on an EARLIER cycle of THIS L*_RD
    //       (req_issued_q, set by hptw_acc_raw and RESET at every RD entry, so it can
    //       NEVER carry a prior level's accept). This is the FSMEDGE/HELDLVL-correct
    //       path and it already rejects the prior-level stale ack: in the cold-walk
    //       stale case the lingering ack lands on the RD-entry cycle BEFORE
    //       req_issued_q has set, so (a) does not fire on it.
    //   (b) SILICON cycle-1 hit: the cache accepts AND acks our single-beat read on
    //       the SAME (first) RD cycle. This is the case FSMEDGE masks and hangs on.
    //       It is a GENUINE first-cycle ack ONLY when the global arm flop is NOT
    //       carried-set (hptw_rd_accepted_q=0): on a real cycle-1 hit the prior
    //       level's own_ack cleared the arm and the accept fires THIS cycle; on the
    //       COLD prior-level stale ack the arm was re-armed in the intervening
    //       L*_ADR (hptw_rd_accepted_q=1) and the ack present is the lingering prior-
    //       level ack with this level's data not yet returned. ~hptw_rd_accepted_q is
    //       THE discriminator (tb_hptw_megapage_skew +SILACK PASS vs
    //       tb_hptw_walk_cache walks 1+ rejecting the 0x...40801 capture).
    wire  cyc1_fresh_ack  = hptw_acc_raw && !hptw_rd_accepted_q;
    wire  req_issued_eff  = (req_issued_q | cyc1_fresh_ack) && hptw_rd_active;
    wire  own_ack_qual    = dcache_ack_o && req_issued_eff;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rd_active_q  <= 1'b0;
            req_issued_q <= 1'b0;
            ack_caught_q <= 1'b0;
        end else begin
            rd_active_q <= hptw_rd_active;
            if (!hptw_rd_active) begin
                req_issued_q <= 1'b0;                          // left RD: re-arm fresh per level
                ack_caught_q <= 1'b0;                          // clear (NO carry into ADR)
            end else begin
                if (hptw_acc_raw)      req_issued_q <= 1'b1;    // our read accepted this RD
                if (own_ack_qual)      ack_caught_q <= 1'b1;    // caught this level's ack (sticky)
                else if (hptw_own_ack) ack_caught_q <= 1'b0;    // walker advanced
            end
        end
    end
    // advance only INSIDE an L*_RD state; live qualified ack OR the sticky latch.
    assign hptw_own_ack = own_ack_qual | (ack_caught_q && hptw_rd_active);
`else
    wire hptw_own_ack = hptw_own_ack_live;
`endif
    assign hptw_bus_stall_input = sel_hptw ? (~hptw_own_ack)
                                           : (~dcache_ack_o | core_req_pending);

`ifdef L2LK_PROBE
    // DEBUG-ONLY (2026-06-27): disambiguate the post-mret HPTW-PTE-read wedge.
    // When sel_hptw is asserted and the HPTW bus stall is held for a long run,
    // dump the L2 handshake so we can tell WHY pte_rvalid_q never fires:
    //   * dwstate==3 (LOOKUP) & accept==0  -> read NEVER ACCEPTED (M-stage empty;
    //     a STATE_LOOKUP accept-gate held inport_accept_o low).
    //   * dwstate==6/7 (REFILL/EVICT) stuck -> miss serviced but pmem/MIG read
    //     never returned (refill-return path).
    //   * dwstate==3 & accept pulsing & ack==0 -> hit but inport_ack never pulses
    //     (LDRET_ACKLATCH / int-ack path).
    // Display-only; macro-off path byte-identical. Fires ONCE per stuck episode.
    integer l2lk_stall_cnt;
    logic   l2lk_warned;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            l2lk_stall_cnt <= 0;
            l2lk_warned    <= 1'b0;
        end else if (sel_hptw & hptw_bus_stall_input) begin
            l2lk_stall_cnt <= l2lk_stall_cnt + 1;
            if ((l2lk_stall_cnt == 200000) & ~l2lk_warned) begin
                l2lk_warned <= 1'b1;
                $display("[%0t] L2LK_PROBE *** HPTW STALL %0d cyc: dwstate=%0d sel_hptw=%b busStall=%b cpu_accept=%b dcache_ack=%b rd_gated=%b wr_gated=%b core_req_pend=%b hptw_addr=%09h ***",
                         $time, l2lk_stall_cnt, dcache_inst.u_core.state_q, sel_hptw, hptw_bus_stall_input,
                         dcache_cpu_accept_o, dcache_ack_o,
                         dcache_rd_gated, (|dcache_wr_gated), core_req_pending, hptw_muxed_addr);
            end
        end else begin
            l2lk_stall_cnt <= 0;
            l2lk_warned    <= 1'b0;
        end
    end
`endif

`ifdef HPTW_NATIVE_ACK
`ifndef SYNTHESIS
    // FIX_HPTW_NATIVE_ACK_DESIGN.md §7: simulation-only equality assertion.
    // On the cycle hptw_own_ack (= pte_rvalid_q) is high, ReadDataM
    // (mem_rdata_mem_cache) must equal the cache data presented on the PRIOR
    // dcache_ack_o cycle — proves the data_rd_q hold (§4b) holds and a separate
    // pte_rdata_q flop is unnecessary. data_rd_q only changes on a new inport_ack_r,
    // which cannot occur while the HPTW issues no new read, so the captured PTE on
    // pte_rvalid_q must match the value the cache acked one edge earlier.
    logic [63:0] hptw_na_data_prev_q;
    logic        hptw_na_ack_prev_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            hptw_na_data_prev_q <= 64'h0;
            hptw_na_ack_prev_q  <= 1'b0;
        end else begin
            // capture the cache data on the cycle it acks (the genuine read-valid edge).
            hptw_na_ack_prev_q  <= sel_hptw & dcache_ack_o & req_issued_eff;
            if (sel_hptw & dcache_ack_o)
                hptw_na_data_prev_q <= mem_rdata_mem_cache;
        end
    end
    always_ff @(posedge clk) begin
        if (reset_n && sel_hptw && pte_rvalid_q && hptw_na_ack_prev_q) begin
            if (mem_rdata_mem_cache !== hptw_na_data_prev_q) begin
                $error("HPTW_NATIVE_ACK: ReadDataM 0x%016x != cache data on prior ack cycle 0x%016x (data_rd_q hold violated)",
                       mem_rdata_mem_cache, hptw_na_data_prev_q);
            end
        end
    end
`endif
`endif

`ifdef MMIO_HPTW_WDOG
    // ============================================================
    // MMIO_HPTW_WDOG — HPTW page-table-walk watchdog (silicon walk hang)
    // ============================================================
    // The page-table walker owns the bus while sel_hptw=1. On silicon the first
    // S-mode PLIC access (kernel init_IRQ ioremap) triggers an HPTW walk that can
    // hang (the create_linear / __set_fixmap re-walk family of silicon defects):
    // the walker stays pinned in an L*_RD state, sel_hptw stays asserted, no
    // retire and no fault, the core freezes forever. There is no timeout on this
    // path either.
    //
    // Fix: a saturating counter that increments every cycle sel_hptw is asserted.
    // On timeout (HPTW_WDOG_TIMEOUT_BIT, 65536 cyc — far above any legitimate
    // walk, which completes in tens of cycles even on a cold L2 miss), raise a
    // load/store access-fault on the stalled MEM-stage op (direction from the
    // walk's MemRWM = {core_mem_read_q, core_mem_write_q}) with stval = the
    // walk's faulting VA (hptw_vaddr_stable). The watchdog-fault flag also masks
    // the HPTW stalls out of atomic_unit_stall (below) so mem_wb_reg_en can
    // assert, the access-fault is captured into the ROB, and the trap commits.
    // The committing trap drives FlushW (= mem_wb_reg_clr) into the HPTW, which
    // terminates the walk cleanly (sel_hptw drops) and clears the latch — a
    // clean architectural trap, no corrupt walker state. This is the accepted
    // alternative from the task spec (force the walk to terminate + raise a
    // load/store access-fault for the stalled MEM op). Mirrors L2_OUTPORT_WDOG.
    // Counter never fires in normal operation; macro-off path byte-identical.
`ifndef HPTW_WDOG_TIMEOUT_BIT
`define HPTW_WDOG_TIMEOUT_BIT 16   // trips at 65536 core_clk cycles
`endif
    logic [`HPTW_WDOG_TIMEOUT_BIT:0] hptw_wdog_q;
    logic                            hptw_wdog_to_w;
    assign hptw_wdog_to_w = sel_hptw & hptw_wdog_q[`HPTW_WDOG_TIMEOUT_BIT];
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                      hptw_wdog_q <= '0;
        else if (!sel_hptw)                hptw_wdog_q <= '0;   // walk done/idle: reset
        else if (hptw_wdog_to_w)           hptw_wdog_q <= '0;   // tripped: reset
        else if (!hptw_wdog_q[`HPTW_WDOG_TIMEOUT_BIT])
                                           hptw_wdog_q <= hptw_wdog_q + 1'b1;  // saturate
    end

    // Sticky walk-watchdog fault: held until the resulting trap flushes the
    // pipeline. Captures the walk VA + direction at the moment the watchdog
    // trips. core_mem_read_q/core_mem_write_q are the registered MemRWM the HPTW
    // is walking on behalf of (data_path.sv ~1937); a hardware A/D-bit write-back
    // walk has core_mem_write_q=1 -> store access-fault, otherwise load.
    logic        hptw_wdog_fault_q;
    logic [63:0] hptw_wdog_va_q;
    logic        hptw_wdog_is_write_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            hptw_wdog_fault_q    <= 1'b0;
            hptw_wdog_va_q       <= '0;
            hptw_wdog_is_write_q <= 1'b0;
        end else if (flush_rst || trap) begin
            hptw_wdog_fault_q    <= 1'b0;   // trap took it: clear
            hptw_wdog_va_q       <= '0;
            hptw_wdog_is_write_q <= 1'b0;
        end else if (hptw_wdog_to_w) begin
            hptw_wdog_fault_q    <= 1'b1;
            hptw_wdog_va_q       <= hptw_vaddr_stable;
            hptw_wdog_is_write_q <= core_mem_write_q;
        end
    end
`endif

`ifdef NOPROG_WDOG
    // ============================================================
    // NOPROG_WDOG — general "no-forward-progress" watchdog
    // ============================================================
    // MMIO_HPTW_WDOG only catches a freeze on the uncached-MMIO FSM (uc_state_q)
    // or an HPTW page-table walk (sel_hptw). The REAL silicon freeze observed
    // after "ftrace: allocated 149 pages" (JTAG abstractcs=0x1004 busy = LSU/bus
    // stuck) can also come from a CACHED d-cache/L2/MIG refill stall, a generic
    // lsu_stall, or an icache_stall — none of which the two specific watchdogs
    // observe. ANY of those three top-level stall terms
    // (atomic_unit_stall | lsu_stall | icache_stall) holding the pipeline forever
    // is a silent core wedge.
    //
    // This watchdog is the catch-all: it watches RETIRE / forward-progress
    // directly. forward_progress asserts whenever the core makes architectural
    // progress (a reg-write or store retires, a trap commits, or an mret/sret
    // retires). A saturating counter resets to 0 on every forward_progress (and
    // on flush/reset) and increments otherwise. On timeout
    // (NOPROG_WDOG_TIMEOUT_BIT, 65536 cyc — FAR above any legitimate
    // back-to-back stall, which is at most tens of cycles even on a cold L2/MIG
    // refill) it latches a sticky fault, captures the faulting context, masks ALL
    // THREE freeze terms so mem_wb_reg_en can pulse, and injects a bus access-
    // fault into the exception_encoder. The committing trap's FlushW
    // (mem_wb_reg_clr) terminates the stalled FSM (walker/LSU/IADU) and clears
    // the latch — a clean architectural trap. The kernel then oopses over the
    // SBI/UART console with PC + scause + stval, so a silent freeze becomes a
    // debuggable fault on any of the cached/LSU/icache paths.
    //
    // Same bounded-watchdog pattern as MMIO_HPTW_WDOG / L2_OUTPORT_WDOG: the
    // bound is far above any real latency so it NEVER fires in normal operation
    // (riscv-dv 70/70 unaffected) and macro-off is byte-identical.
`ifndef NOPROG_WDOG_TIMEOUT_BIT
`define NOPROG_WDOG_TIMEOUT_BIT 16   // trips at 65536 core_clk cycles
`endif
    // forward_progress: ANY architectural retire/commit this cycle.
    //   commit_reg        — a register-writing instr retired (rob.sv commit)
    //   commit_store      — a store retired
    //   trap              — a trap committed (also clears the latch)
    //   commit_trap_mret  — an mret retired
    //   commit_trap_sret  — an sret retired
    wire noprog_forward_progress = commit_reg | commit_store | trap
                                 | commit_trap_mret | commit_trap_sret;

    logic [`NOPROG_WDOG_TIMEOUT_BIT:0] noprog_wdog_q;
    logic                              noprog_wdog_to_w;
    assign noprog_wdog_to_w = ~noprog_forward_progress
                            &  noprog_wdog_q[`NOPROG_WDOG_TIMEOUT_BIT];
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                            noprog_wdog_q <= '0;
        else if (noprog_forward_progress || flush_rst || trap)
                                                 noprog_wdog_q <= '0;   // progress/flush: reset
        else if (noprog_wdog_to_w)               noprog_wdog_q <= '0;   // tripped: reset
        else if (!noprog_wdog_q[`NOPROG_WDOG_TIMEOUT_BIT])
                                                 noprog_wdog_q <= noprog_wdog_q + 1'b1;  // saturate
    end

    // Faulting-context classification (combinational, sampled at trip):
    // is a MEM load/store the stalled op? Prefer the registered MemRWM (the op
    // the LSU/HPTW are servicing). uncached_stall (UC FSM busy) and sel_hptw
    // (walk in progress) also imply a MEM data access. If none of those, treat
    // the freeze as an instruction fetch stall (icache).
    wire   noprog_mem_op   = core_mem_read_q | core_mem_write_q
                           | core_mem_read   | core_mem_write
                           | uncached_stall  | sel_hptw;
    wire   noprog_is_write = core_mem_write_q | core_mem_write
                           | (uncached_stall & uc_is_write_q);

    // Sticky no-progress fault: held until the committing trap flushes the
    // pipeline (flush_rst | trap). Captures the faulting context at the trip:
    //   - MEM data access  -> load/store access-fault, stval = data VA
    //     (mem_addr is the MEM-stage virtual effective address; for a walk in
    //      progress use the stable walk VA).
    //   - fetch stall      -> instruction access-fault, stval/sepc = fetch PC
    //     (current_pc_mem — the PC of the instruction that cannot make progress).
    logic        noprog_wdog_fault_q;
    logic        noprog_is_mem_q;      // 1 = load/store AF ; 0 = instr AF
    logic        noprog_is_write_q;    // (mem case) 1 = store AF, 0 = load AF
    logic [63:0] noprog_tval_q;        // stval/mtval value
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            noprog_wdog_fault_q <= 1'b0;
            noprog_is_mem_q     <= 1'b0;
            noprog_is_write_q   <= 1'b0;
            noprog_tval_q       <= '0;
        end else if (flush_rst || trap) begin
            noprog_wdog_fault_q <= 1'b0;   // trap took it: clear
            noprog_is_mem_q     <= 1'b0;
            noprog_is_write_q   <= 1'b0;
            noprog_tval_q       <= '0;
        end else if (noprog_wdog_to_w) begin
            noprog_wdog_fault_q <= 1'b1;
            noprog_is_mem_q     <= noprog_mem_op;
            noprog_is_write_q   <= noprog_is_write;
            noprog_tval_q       <= noprog_mem_op
                                 ? (sel_hptw ? hptw_vaddr_stable : mem_addr)
                                 : current_pc_mem;
        end
    end

    // Release wires consumed by the three freeze terms. noprog_release is the
    // mask applied to atomic_unit_stall / lsu_stall / icache_stall. Constant-0
    // until the watchdog fires, so normal operation is unaffected.
    wire noprog_release = noprog_wdog_fault_q;

    // exception_encoder fault selects (same style as the MMIO_HPTW_WDOG mux):
    wire        noprog_load_af  = noprog_wdog_fault_q &  noprog_is_mem_q & ~noprog_is_write_q;
    wire        noprog_store_af = noprog_wdog_fault_q &  noprog_is_mem_q &  noprog_is_write_q;
    wire        noprog_instr_af = noprog_wdog_fault_q & ~noprog_is_mem_q;
    wire        noprog_any      = noprog_wdog_fault_q;
    wire [63:0] noprog_tval     = noprog_tval_q;
`endif

    typedef enum logic [1:0] {
        IDLE,
        WAIT_ACCEPT,
        WAIT_ACK,
        REQ_DONE  // New state to break the deadlock
    } state_t;

    // Register to remember which PC we just finished servicing
    logic [5:0] last_serviced_pc;
    state_t state_q, state_d;
    logic hptw_req_active, hptw_pipeline_stall;

    // Use the ACTUAL gated D-cache request signals (dcache_rd_gated / dcache_wr_gated)
    // instead of the raw hptw_muxed_rw. This is critical because:
    //   1. ~sel_hptw ensures we only track core requests (not HPTW PTE reads).
    //   2. dcache_rd_gated is already gated by ~DTLBMissM, so when there's a
    //      DTLB miss the FSM stays in IDLE and does NOT consume the HPTW's ACK.
    //      Using the raw hptw_muxed_rw would start the FSM even though the
    //      D-cache read is suppressed, leading to a desynchronisation where the
    //      FSM reaches REQ_DONE on the HPTW's PTE ACK and the core's load
    //      never completes.
    assign hptw_req_active = ~sel_hptw & (dcache_rd_gated | |dcache_wr_gated);

    // --------------------------------------------------------
    // NEXT STATE LOGIC
    // --------------------------------------------------------
    always_comb begin
        state_d = state_q; 
        dummy_ack = 1'b0;  // default: no ack

        case (state_q)
            IDLE: begin
                if (hptw_req_active) begin
                    dummy_ack = 0;
                    // OPTIONAL OPTIMIZATION:
                    // If we somehow looped back to IDLE but the PC hasn't changed 
                    // (and it's the same request), jump straight to REQ_DONE to avoid re-stalling.
                    // if (current_pc_mem == last_serviced_pc) begin
                    //     state_d = REQ_DONE;
                    // end
                    // else 
                    if (dcache_cpu_accept_o) 
                        state_d = WAIT_ACK;
                    else              
                        state_d = WAIT_ACCEPT;
                end
            end

            WAIT_ACCEPT: begin
                if (dcache_cpu_accept_o) 
                    state_d = WAIT_ACK;
            end

            WAIT_ACK: begin
                if (dcache_ack_o) begin
                    // Don't go to IDLE yet! Go to REQ_DONE.
                    state_d = REQ_DONE; 
                    dummy_ack = 1;
                end
                else
                    dummy_ack = 0;
            end
            
            REQ_DONE: begin
                dummy_ack = 0;
                // DEADLOCK BREAKER:
                // We stay here (unstalled) until the pipeline actually advances.
                // We know it advanced if the PC changes or the request drops.
                if ((st_comm_rob_id_o != last_serviced_pc) || !hptw_req_active) begin
                    state_d = IDLE;
                end
                // Else: Stay in REQ_DONE, keep stall = 0, wait for I-Cache to release.
            end

            default: state_d = IDLE;
        endcase
    end

    // --------------------------------------------------------
    // STALL LOGIC (Combinational)
    // --------------------------------------------------------
    always_comb begin
        hptw_pipeline_stall = 1'b0;

        case (state_q)
            IDLE: begin
                // Stall if active request, UNLESS we already serviced this PC
                if (hptw_req_active)
                    hptw_pipeline_stall = 1'b1;
                else
                    hptw_pipeline_stall = 1'b0;
            end
            WAIT_ACCEPT: hptw_pipeline_stall = 1'b1;
            WAIT_ACK:    hptw_pipeline_stall = ~dummy_ack; 
            REQ_DONE:    hptw_pipeline_stall = 1'b0; // Explicitly UNSTALL
            default:     hptw_pipeline_stall = 1'b0;
        endcase
`ifdef DPRECHECK_FIX
        if (dprecheck_hold) hptw_pipeline_stall = 1'b1;
`endif
    end

    // --------------------------------------------------------
    // SEQUENTIAL LOGIC
    // --------------------------------------------------------
    always_ff @(posedge clk or negedge reset_n) begin
    if (~reset_n) begin
        state_q <= IDLE;
        last_serviced_pc <= '0; // Set to all 1s (invalid ID)
    end else begin
            state_q <= state_d;
            
            // Capture the PC when we receive an ACK
            if (state_q == WAIT_ACK && dcache_ack_o) begin
                last_serviced_pc <= st_comm_rob_id_o; // Ensure 'current_pc' is the signal for the MEM stage
            end
        end
    end

`ifdef L2ACK_WDOG
    // ============================================================
    // L2ACK_WDOG — L2-core inport-ack watchdog (silicon cached/HPTW freeze)
    // ============================================================
    // GROUND-TRUTH silicon freeze (instrumentation-confirmed): on the first
    // access to a fresh page the kernel hard-freezes on an HPTW PTE read or a
    // cached load -> the L2 cache core (l2_cache_core_vipt.sv state_q) NEVER
    // returns its inport ack -> DCacheBusStallM (= hptw_bus_stall_input, the
    // d-cache bus stall feeding the HPTW/core) is stuck HIGH forever -> the
    // core freezes (commit_reg quiet, no retire, no fault). The L2 may be wedged
    // in LOOKUP/EVICT before launching the refill (read_active stays 0), OR it
    // asserts inport_ack_o but the pulse is missed on silicon (Common Issue #6:
    // inport_data_rd_o / the ack are combinational and NOT stable post-ack).
    //
    // This watchdog is LOCAL to the L2-core inport-ack path. It monitors ONLY the
    // cached / HPTW d-cache request handshake (NOT the uncached-MMIO FSM — that
    // is MMIO_HPTW_WDOG's job, gated on uc_state/sel_hptw). The "L2 request
    // outstanding, no ack" condition unifies the two freeze cases the trace
    // shows, both of which leave hptw_bus_stall_input pinned high:
    //   * core cached load/store : the dummy_ack FSM is parked in WAIT_ACK (the
    //     request was accepted by the L2, awaiting inport_ack_o). hptw_pipeline_
    //     stall = ~dummy_ack = 1 forever.
    //   * HPTW PTE read           : sel_hptw=1 and the walker's own read was
    //     accepted (hptw_rd_accepted_q) but its inport ack never returns, so
    //     hptw_own_ack stays 0 and the walker is pinned in an L*_RD state.
    // In BOTH cases the L2 has ACCEPTED an inport request and owes an inport_ack
    // that never comes. We count cycles in that state with NO dcache_ack_o.
    //
    // On timeout (L2ACK_WDOG_TIMEOUT_BIT, 65536 cyc — FAR above any legitimate
    // MIG/L2 refill latency, which completes in tens of cycles even on a cold
    // miss through the mig_clk CDC, so it can NEVER fire in normal operation),
    // we do the SAFE thing: latch a sticky watchdog fault (l2ack_wdog_fault_q)
    // plus the stuck access address (l2ack_wdog_addr_q) and direction
    // (l2ack_wdog_is_write_q). The fault flag:
    //   (1) masks the L2-core stalls (hptw_stall | hptw_pipeline_stall) out of
    //       atomic_unit_stall via l2ack_wdog_release (below) — this releases THIS
    //       stalled request ONLY. It does NOT touch uncached_stall, lsu_stall, or
    //       any broad pipeline stall, so it cannot brick early boot the way a
    //       broad re-gate (NOPROG) did.
    //   (2) is OR'd into the exception_encoder as a load/store ACCESS-FAULT
    //       (scause 5/7) on the stalled MEM op, with stval = the stuck access
    //       address (a page-table PTE addr 0x80xxxxxx for an HPTW read, or the
    //       data addr for a cached load/store).
    // The released stall lets mem_wb_reg_en assert, the access-fault is captured
    // into the ROB and committed; the committing trap's FlushW resets the walker
    // / FSM and clears the latch -> a clean architectural trap, UART-printable
    // oops (sepc = the wedged kernel PC, scause = load vs store, stval = which
    // address wedged). Mirrors the MMIO_HPTW_WDOG / L2_OUTPORT_WDOG pattern.
    // Counter never fires in normal operation; macro-off path byte-identical.
`ifndef L2ACK_WDOG_TIMEOUT_BIT
`define L2ACK_WDOG_TIMEOUT_BIT 16   // trips at 65536 core_clk cycles
`endif
    // L2 inport request outstanding (accepted by L2, owed an inport_ack), on the
    // cached/HPTW path only. Excludes the uncached-MMIO FSM by construction:
    // WAIT_ACK is the dummy_ack FSM (core cached, ~sel_hptw by hptw_req_active),
    // and the HPTW term is sel_hptw-gated.
    wire l2ack_req_outstanding = (state_q == WAIT_ACK)
                               | (sel_hptw & hptw_rd_accepted_q);
    // stalled = an L2 request is outstanding AND no inport ack this cycle.
    wire l2ack_stalled = l2ack_req_outstanding & ~dcache_ack_o;

    logic [`L2ACK_WDOG_TIMEOUT_BIT:0] l2ack_wdog_q;
    logic                             l2ack_wdog_to_w;
    assign l2ack_wdog_to_w = l2ack_stalled & l2ack_wdog_q[`L2ACK_WDOG_TIMEOUT_BIT];
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                       l2ack_wdog_q <= '0;
        else if (!l2ack_stalled)            l2ack_wdog_q <= '0;   // ack/idle: reset
        else if (l2ack_wdog_to_w)           l2ack_wdog_q <= '0;   // tripped: reset
        else if (!l2ack_wdog_q[`L2ACK_WDOG_TIMEOUT_BIT])
                                            l2ack_wdog_q <= l2ack_wdog_q + 1'b1;  // saturate
    end

    // Sticky L2-ack-watchdog fault: held until the resulting trap flushes the
    // pipeline. Captures the stuck access address + direction at trip time.
    //   * HPTW read  -> stval = the page-table PTE physical addr being read
    //                   (the L2 inport addr the walker presented = hptw_muxed_addr,
    //                   captured here as hptw_vaddr_stable for diagnosis; the PTE
    //                   read addr lives on dcache_addr_muxed = hptw_muxed_addr).
    //   * cached op  -> stval = the data physical addr (mem_addr_mem).
    // Direction: an HPTW A/D-bit write-back or a core store -> store access-fault,
    // otherwise load access-fault.
    logic        l2ack_wdog_fault_q;
    logic [63:0] l2ack_wdog_addr_q;
    logic        l2ack_wdog_is_write_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            l2ack_wdog_fault_q    <= 1'b0;
            l2ack_wdog_addr_q     <= '0;
            l2ack_wdog_is_write_q <= 1'b0;
        end else if (flush_rst || trap) begin
            l2ack_wdog_fault_q    <= 1'b0;   // trap took it: clear
            l2ack_wdog_addr_q     <= '0;
            l2ack_wdog_is_write_q <= 1'b0;
        end else if (l2ack_wdog_to_w) begin
            l2ack_wdog_fault_q    <= 1'b1;
            // Stuck address: the actual L2 inport address presented this cycle.
            // For the HPTW path that is the PTE physical addr (dcache_addr_muxed =
            // hptw_muxed_addr); for the core path it is mem_addr_mem. dcache_addr_
            // muxed already selects between them by sel_hptw.
            l2ack_wdog_addr_q     <= {32'h0, dcache_addr_muxed[31:0]};
            // direction: HPTW write-back (core_mem_write_q under sel_hptw) or a
            // core store (any non-zero dcache_wr_gated) -> store; else load.
            l2ack_wdog_is_write_q <= sel_hptw ? core_mem_write_q : (|dcache_wr_gated);
        end
    end
    // Release: mask the L2-core stalls so the access-fault can reach WB. LOCAL to
    // the hptw_stall / hptw_pipeline_stall terms (see atomic_unit_stall below).
    wire l2ack_wdog_release = l2ack_wdog_fault_q;
`endif // L2ACK_WDOG

`ifdef GIVEUP_FAULT_ALLPATHS
    // ============================================================
    // GIVEUP_FAULT_ALLPATHS (2026-07-18) — surface EVERY L2 read give-up as a trap
    // ============================================================
    // The baseline L2_GIVEUP_FAULT path (l2_giveup_err_mem, ~line 2801) raises a
    // load/store access-fault ONLY when the give-up completes on a DEMANDING op that
    // is in MEM this cycle AND ~sel_hptw. Two give-up classes escape it and stay
    // SILENT — the poisonfix "hangs at RCU, no oops" symptom:
    //   (1) HPTW PTE-read give-up (sel_hptw=1): masked by the ~sel_hptw gate; the
    //       walker just consumes zeroed/torn PTE data (best case a page-fault, worst
    //       case a torn-but-plausible PTE -> silent bad translation).
    //   (2) squashed / wrong-path load give-up: the refill still completes+gives up,
    //       but the demanding load was flushed, so no valid MEM op carries the fault
    //       and it is discarded.
    // This sticky latch is PATH-AGNOSTIC: the L2 core's error_q (inport_error_o =
    // dcache_giveup_error_w) sets on the FORCED errored give-up completion regardless
    // of the requester, so giveup_pulse_w below catches demand, speculative AND HPTW
    // give-ups. It remembers a give-up happened and forces a precise access-fault at
    // the NEXT VALID MEM instruction (rides a real committing op so sepc is
    // meaningful), with stval overridden to the captured give-up address. A give-up
    // can therefore NEVER be silent -> always a UART oops. Cleared when the resulting
    // trap flushes the pipeline. Arms only on a real lost-beat give-up -> macro-off
    // BYTE-IDENTICAL, riscv-dv unchanged.
    //
    // SILICON DECISION VALUE: if a give-up is the boot-hang corruption, this bitstream
    // turns the silent RCU hang into a clean load/store access-fault oops (scause 5/7,
    // sepc = faulting kernel PC, stval = give-up phys addr) -> give-up CONFIRMED +
    // localized. If it STILL hangs silently, NO give-up fired -> the corruption is a
    // torn-but-arriving beat (rvalid=1/OKAY, wrong data, no error flag) -> pivot to
    // the CDC / id-adapter read-data path.
    wire giveup_pulse_w = dcache_giveup_error_w & dcache_ack_o;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            giveup_fault_q   <= 1'b0;
            giveup_addr_q    <= '0;
            giveup_is_hptw_q <= 1'b0;
        end else if (flush_rst || trap) begin
            giveup_fault_q   <= 1'b0;   // the injected give-up trap took it: clear
            giveup_addr_q    <= '0;
            giveup_is_hptw_q <= 1'b0;
        end else if (giveup_pulse_w) begin
            giveup_fault_q   <= 1'b1;
            // Captured give-up address: the L2 inport addr presented this cycle
            // (dcache_addr_muxed selects the HPTW PTE phys addr vs the data phys
            // addr by sel_hptw), so stval points at what actually gave up.
            giveup_addr_q    <= {32'h0, dcache_addr_muxed[31:0]};
            giveup_is_hptw_q <= sel_hptw;
        end
    end
    // Inject on the next VALID MEM instruction; categorize by that op so a store is
    // suppressed correctly (the LSU-op suppression above holds the store off memory,
    // and this raises the matching store access-fault so it retires as a trap).
    wire        gaf_inject      = giveup_fault_q & inst_valid_mem;
    wire        gaf_is_store_op = mem_write_req_mem | is_atomic_mem;
    wire        gaf_load_inj    = gaf_inject & ~gaf_is_store_op;
    wire        gaf_store_inj   = gaf_inject &  gaf_is_store_op;
`endif // GIVEUP_FAULT_ALLPATHS

`ifdef GIVEUP_DETECT
    // Observation-only STICKY give-up detector. NO control-flow effect: records "a
    // give-up/rresp EVER fired" for D and I, read via read-only CSR 0xFC0 (DM abstract
    // read after halt, or in-band csrr). Taps RAW events: D = cache_mem_out_error &
    // cache_mem_out_ack (the l2_cache_outport read give-up pulse, present regardless of
    // L2_GIVEUP_FAULT); I = icache_fetch_err_i (exists only under L2_GIVEUP_FAULT).
    // Set-and-hold-to-reset; RHS reads only -> off byte-identical, on inert.
    // Plus (advisor 2026-08-01) the WATCHDOG-TIMEOUT observation — the pivotal question for
    // AXI4 same-ID candidate #1: does the read watchdog EVER fire (re-issue) on a real boot?
    // dcache_wdog_ever_q = a re-issue ever pended (gd_retry); dcache_retry_max_q = max retries.
    // 0xFC0=0 for both -> watchdog never fired -> #1 (and give-up #3) INERT -> branch dead.
    logic dcache_giveup_ever_q, icache_giveup_ever_q;
    logic dcache_wdog_ever_q; logic [3:0] dcache_retry_max_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dcache_giveup_ever_q <= 1'b0;
            icache_giveup_ever_q <= 1'b0;
            dcache_wdog_ever_q   <= 1'b0;
            dcache_retry_max_q   <= 4'd0;
        end else begin
            if (cache_mem_out_error & cache_mem_out_ack) dcache_giveup_ever_q <= 1'b1;
            if (gd_retry)                                dcache_wdog_ever_q   <= 1'b1;
            if (gd_retry_cnt > dcache_retry_max_q)       dcache_retry_max_q   <= gd_retry_cnt;
`ifdef L2_GIVEUP_FAULT
            if (icache_fetch_err_i)                      icache_giveup_ever_q <= 1'b1;
`endif
        end
    end
`endif

    // assign dcache_stall = (hptw_muxed_rw[0] | hptw_muxed_rw[1]) & ~dcache_ack_o;
    // assign wait_for_dcache_ready = (hptw_muxed_rw[0] | hptw_muxed_rw[1]) & ~dcache_cpu_accept_o;
    // assign atomic_unit_stall = aac_stall | hptw_stall | dcache_stall | wait_for_dcache_ready;
`ifdef MMIO_HPTW_WDOG
    // When the HPTW-walk watchdog has tripped, release the HPTW stalls so the
    // pipeline can advance, mem_wb_reg_en asserts, and the access-fault is
    // captured into the ROB + committed. The committing trap's FlushW then
    // resets the walker. uncached_stall is NOT masked here (the UC watchdog
    // releases it natively via uc_ack_q). hptw_wdog_release is constant-0 until
    // the walk watchdog fires, so normal operation is unaffected.
    wire hptw_wdog_release = hptw_wdog_fault_q;
`endif
`ifndef NOPROG_WDOG
`ifdef HPTW_STORE_ORDER_FIX
    // HPTW_STORE_ORDER_FIX (Layer 1): sfence.vma must order prior page-table stores
    // before subsequent implicit address translations. SFENCE_DRAIN_FIX stalled the
    // sfence only until the LSU store queue emptied (lsu_store_drained) — but a store
    // can have left the LSU queue and been ACCEPTED by the cache while it is still
    // committing into the L2 data RAM (M-stage write not yet settled). The HPTW walk
    // that fires right after the fence could then read the stale (pre-store) PTE on
    // the silicon Read-First TDP BRAM. Here we AND in l2_store_settled (the cache is
    // in STATE_LOOKUP with NO M-stage write pending), so the sfence holds until the
    // store has BOTH left the LSU queue AND settled into the L2 data RAM — a true
    // L2-commit barrier. Same no-deadlock argument as SFENCE_DRAIN_FIX: stores keep
    // flowing to L2 while the sfence waits; the stall deasserts the cycle both
    // conditions are met. (Layer 2 — the data-RAM WRITE_FIRST bypass — independently
    // makes any store-vs-walk same-row collision return fresh data, so this Layer 1
    // is belt-and-suspenders for the drain-then-walk ordering.)
    wire sfence_drain_stall = sfencevmaM & ~(lsu_store_drained & l2_store_settled);
`ifdef MMIO_HPTW_WDOG
`ifdef L2ACK_WDOG
`ifdef WFI_WAIT
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall;
`else
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall;
`endif
`else
`ifdef WFI_WAIT
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall;
`else
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall;
`endif
`endif
`else
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall;
`else
    assign atomic_unit_stall = hptw_stall | hptw_pipeline_stall | uncached_stall | sfence_drain_stall | fencei_drain_stall;
`endif
`endif
`elsif SFENCE_DRAIN_FIX
    // SFENCE_DRAIN_FIX (2026-06-17): RISC-V sfence.vma must order prior page-table
    // stores before subsequent implicit address translations. The LSU has NO store
    // drain on sfence (grep `sfence` in lsu/*.sv => nothing; sfencevmaM only drives
    // TLBFlush + a re-fetch). On silicon a just-written PTE (a cached store) sits in
    // the LSU store queue draining to L2 over many cycles (slow mig_clk CDC) while
    // the post-sfence fixmap access TLB-misses and the HPTW reads that PTE from L2
    // via the sel_hptw->dcache path, which BYPASSES store-to-load forwarding (the
    // st_fwd path is only for core loads). The walk reads the STALE PTE -> wrong
    // translation -> Linux hangs in create_linear_mapping_page_table / __set_fixmap.
    // Zero-delay sim drains in ~1 cycle so it never raced; this is sim-invisible.
    //
    // Fix: hold the sfence.vma in MEM (assert atomic_unit_stall) until the store
    // queue is fully drained (lsu_store_drained = both comp_q + comm_q empty), THEN
    // let TLBFlush + re-fetch proceed. The store path drains INDEPENDENTLY of this
    // stall (sel_st_trans_o in lsu_controller is not gated by atomic_unit_stall, same
    // as the AMO_DRAIN precedent), so there is NO deadlock: the stores keep flowing to
    // L2 while the sfence waits, and the stall deasserts the cycle the queue empties.
    // When the store queue is already empty an sfence does NOT stall (drain=1 -> 0).
    //
    // Interaction with the 2026-06-14 TLBFlush one-shot (sfencevma_seen_q): holding
    // sfencevmaM high LONGER (during the drain stall) is SAFE — the one-shot still
    // fires TLBFlush for exactly one cycle (the first cycle sfencevmaM & ~seen_q &
    // ~DTLBWriteM & ~ITLBWriteF). Note TLBFlush can fire on cycle 0 of the stall
    // (before drain completes); that is fine — the sfence then re-fetches (line ~482)
    // after the stall releases, and the post-sfence implicit walk (the thing the
    // PTE-visibility ordering protects) cannot begin until the sfence retires, which
    // it cannot until lsu_store_drained=1. So the ordering guarantee holds regardless
    // of when in the stall window the one-shot flush fired.
    wire sfence_drain_stall = sfencevmaM & ~lsu_store_drained;
`ifdef MMIO_HPTW_WDOG
`ifdef L2ACK_WDOG
`ifdef WFI_WAIT
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall;
`else
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall;
`endif
`else
`ifdef WFI_WAIT
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall;
`else
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall;
`endif
`endif
`else
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall;
`else
    assign atomic_unit_stall = hptw_stall | hptw_pipeline_stall | uncached_stall | sfence_drain_stall | fencei_drain_stall;
`endif
`endif
`else
`ifdef MMIO_HPTW_WDOG
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | fencei_drain_stall;
`else
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release) | uncached_stall | fencei_drain_stall;
`endif
`else
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~l2ack_wdog_release) | uncached_stall | fencei_drain_stall;
`else
    assign atomic_unit_stall = hptw_stall | hptw_pipeline_stall | uncached_stall | fencei_drain_stall;
`endif
`endif
`endif
`else
    // ============================================================
    // NOPROG_WDOG variant of the atomic_unit_stall driver.
    // Identical to the macro-off path EXCEPT the whole result is masked by
    // ~noprog_release so a tripped no-progress watchdog releases atomic_unit_stall
    // (covers the HPTW/uncached/sfence-drain stalls that compose it). The
    // MMIO_HPTW_WDOG hptw_wdog_release masking is preserved where it applies.
    // sfence_drain_stall is recomputed identically per the active drain-fix macro.
`ifdef HPTW_STORE_ORDER_FIX
    wire sfence_drain_stall = sfencevmaM & ~(lsu_store_drained & l2_store_settled);
`ifdef MMIO_HPTW_WDOG
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall) & ~noprog_release | fencei_drain_stall;
`else
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release) | uncached_stall | sfence_drain_stall) & ~noprog_release | fencei_drain_stall;
`endif
`else
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall) & ~noprog_release | fencei_drain_stall;
`else
    assign atomic_unit_stall = (hptw_stall | hptw_pipeline_stall | uncached_stall | sfence_drain_stall) & ~noprog_release | fencei_drain_stall;
`endif
`endif
`elsif SFENCE_DRAIN_FIX
    wire sfence_drain_stall = sfencevmaM & ~lsu_store_drained;
`ifdef MMIO_HPTW_WDOG
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall) & ~noprog_release | fencei_drain_stall;
`else
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release) | uncached_stall | sfence_drain_stall) & ~noprog_release | fencei_drain_stall;
`endif
`else
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall) & ~noprog_release | fencei_drain_stall;
`else
    assign atomic_unit_stall = (hptw_stall | hptw_pipeline_stall | uncached_stall | sfence_drain_stall) & ~noprog_release | fencei_drain_stall;
`endif
`endif
`else
`ifdef MMIO_HPTW_WDOG
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall) & ~noprog_release | fencei_drain_stall;
`else
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release) | uncached_stall) & ~noprog_release | fencei_drain_stall;
`endif
`else
`ifdef L2ACK_WDOG
    assign atomic_unit_stall = (((hptw_stall | hptw_pipeline_stall) & ~l2ack_wdog_release) | uncached_stall) & ~noprog_release | fencei_drain_stall;
`else
    assign atomic_unit_stall = (hptw_stall | hptw_pipeline_stall | uncached_stall) & ~noprog_release | fencei_drain_stall;
`endif
`endif
`endif
`endif // NOPROG_WDOG



    // ============================================
    //               Exception Encoder
    // ============================================
    logic [5:0] e_code_mem;
    logic pc_in_boot_rom;
    logic pc_in_imem;
    logic [63:0] mtval;
    logic [63:0] stval;
    
    assign pc_in_boot_rom        = (current_pc_mem & 64'hFFFFF000) == 64'hFFFFF000;
`ifdef tracer    // allow double space for tracer 64kb
    assign pc_in_imem            = (current_pc_mem & 64'hFFFF0000) == 64'h80000000;
`else 
    assign pc_in_imem            = (current_pc_mem & 64'hFFFF8000) == 64'h80000000;
`endif
    // Instruction address misaligned: detect when a taken branch/jump in MEM stage
    // has a target address that is not 4-byte aligned (IALIGN=32, no RVC).
    // pc_sel_mem=1 iff a redirect is being taken; |pc_jump_mem[1:0] checks both
    // misalignment bits.  Because trap has priority over pc_sel_mem in the
    // next_pc_if1 mux, the IFU is automatically sent to the handler and never
    // fetches from the misaligned address.
    // ACT/Sail concordia2-rv64ima has Zca=false (IALIGN=32): trap on any [1:0]!=00.
    // The old pc_jump_mem[0]-only check missed taken branches to +6 (target [1:0]=10),
    // so ExceptionsSm misaligned-branch coverpoints never trapped.
    assign inst_addr_malign_mem  = pc_sel_mem_v & |pc_jump_mem[1:0];
    // assign inst_access_fault_mem = inst_valid_mem & ~(pc_in_boot_rom | pc_in_imem);
`ifdef INST_AF_ENABLE
    // AUDIT-FIX CORE-B2 (cvw IFU PMA fetch-fault; cva6_mmu.sv:477): the core could
    // NEVER take an instruction access-fault — the detection was commented out and
    // the signal tied to 0. In bare/M-mode (OpenSBI) there was therefore ZERO fetch-
    // fault coverage; a wild jump to unbacked PA fetched garbage instead of trapping
    // scause=1. In sv39 mode the MMU/HPTW path (instr_af_mem) already covers fetch
    // faults, so this bare-mode check is gated by ~mmu_active_w to avoid double/
    // spurious faults. A dedicated fetch-PA pmachecker (ExecuteAccessF=1) on the
    // MEM-stage PC (VA==PA in bare mode) drives PMAInstrAccessFaultF. Gated behind
    // INST_AF_ENABLE because it is a structural addition that must be DV-verified to
    // not fault legit fetches across the full DRAM/boot-ROM/peripheral map; macro-off
    // path is byte-identical (inst_access_fault_mem = '0).
    logic pma_fetch_af;
    pmachecker #(P) fetch_stage_pma(
        .PhysicalAddress(current_pc_mem[P.PA_BITS-1:0]),
        .Size(2'b10),
        .CMOpM('b0),
        .AtomicAccessM(1'b0),
        .ExecuteAccessF(1'b1),
        .WriteAccessM(1'b0),
        .ReadAccessM(1'b0),
        .PBMemoryType(2'b00),
        .Cacheable(),
        .Idempotent(),
        .SelTIM(),
        .PMAInstrAccessFaultF(pma_fetch_af),
        .PMALoadAccessFaultM(),
        .PMAStoreAmoAccessFaultM()
    );
    assign inst_access_fault_mem = inst_valid_mem & ~mmu_active_w & pma_fetch_af;
`else
     assign inst_access_fault_mem = '0;
`endif
    assign e_code_mem[5] = 1'b0;
    

`ifdef MMIO_HPTW_WDOG
    // MMIO_HPTW_WDOG: OR the UC-FSM + HPTW-walk watchdog access-faults into the
    // exception_encoder so a timed-out MMIO transaction (UC) or page-table walk
    // (HPTW) surfaces as a clean load/store access-fault (scause 5/7) instead of
    // a silent freeze. Direction comes from the latched watchdog flags. The
    // faulting address (stval) is overridden to the stuck MMIO PA (uc_wdog_addr_q,
    // typically 0x21xxxxxx for the PLIC) or the walk VA (hptw_wdog_va_q). The UC
    // address takes priority in the unlikely case both latch (they are on
    // mutually-exclusive paths: sel_hptw vs ~sel_hptw, so this is belt-and-braces).
    wire        wdog_load_af  = (uc_wdog_fault_q   & ~uc_wdog_is_write_q)
                              | (hptw_wdog_fault_q & ~hptw_wdog_is_write_q);
    wire        wdog_store_af = (uc_wdog_fault_q   &  uc_wdog_is_write_q)
                              | (hptw_wdog_fault_q &  hptw_wdog_is_write_q);
    wire        wdog_any      = uc_wdog_fault_q | hptw_wdog_fault_q;
    wire [63:0] wdog_tval     = uc_wdog_fault_q ? {32'h0, uc_wdog_addr_q}
                                                : hptw_wdog_va_q;
    wire        ee_load_af    = load_access_fault_mem      | wdog_load_af;
    wire        ee_store_af   = store_amo_access_fault_mem | wdog_store_af;
    wire [63:0] ee_lsu_addr   = wdog_any ? wdog_tval : mem_addr;
`endif
`ifdef NOPROG_WDOG
    // NOPROG_WDOG: OR the no-progress watchdog access-faults into the
    // exception_encoder. Composes ON TOP of the MMIO_HPTW_WDOG selects when that
    // macro is also enabled (the two are orthogonal: MMIO_HPTW_WDOG catches the
    // specific UC/HPTW phases; NOPROG_WDOG is the catch-all on retire). A MEM
    // data freeze -> load/store access-fault (scause 5/7) with stval = the stuck
    // data VA; a fetch freeze -> instruction access-fault (scause 1) with
    // stval/sepc = the fetch PC. The watchdog tval overrides the normal faulting
    // address when np_any is set.
    wire        np_any = noprog_any;
`ifdef MMIO_HPTW_WDOG
    wire        np_load_af   = ee_load_af  | noprog_load_af;
    wire        np_store_af  = ee_store_af | noprog_store_af;
    wire [63:0] np_lsu_addr  = noprog_any ? noprog_tval : ee_lsu_addr;
`else
    wire        np_load_af   = load_access_fault_mem      | noprog_load_af;
    wire        np_store_af  = store_amo_access_fault_mem | noprog_store_af;
    wire [63:0] np_lsu_addr  = noprog_any ? noprog_tval : mem_addr;
`endif
    wire        np_instr_af  = (inst_access_fault_mem | instr_af_mem) | noprog_instr_af;
    // For an instruction-fetch freeze the faulting address (sepc/stval) is the
    // fetch PC, captured in noprog_tval. Otherwise the normal misalign/PC select.
    wire [63:0] np_inst_addr = noprog_instr_af ? noprog_tval
                             : (inst_addr_malign_mem ? pc_jump_mem : current_pc_mem);
`endif
`ifdef L2ACK_WDOG
    // L2ACK_WDOG: OR the L2-core inport-ack watchdog access-fault into the
    // exception_encoder. Composes ON TOP of whatever base selects are active
    // (NOPROG_WDOG > MMIO_HPTW_WDOG > plain), so the macros stack. A stalled L2
    // cached load / HPTW PTE read -> load/store access-fault (scause 5/7) with
    // stval = the stuck L2 inport address (l2ack_wdog_addr_q: a PTE phys addr
    // 0x80xxxxxx for an HPTW read, or the data phys addr for a cached op). When
    // l2ack_wdog_fault_q is set, the watchdog tval overrides the base lsu addr.
    wire        l2ack_load_af   = l2ack_wdog_fault_q & ~l2ack_wdog_is_write_q;
    wire        l2ack_store_af  = l2ack_wdog_fault_q &  l2ack_wdog_is_write_q;
    // Base selects = the highest-priority existing tier (mirrors the encoder
    // port-connect priority below).
`ifdef NOPROG_WDOG
    wire        la_base_load_af  = np_load_af;
    wire        la_base_store_af = np_store_af;
    wire [63:0] la_base_lsu_addr = np_lsu_addr;
`elsif MMIO_HPTW_WDOG
    wire        la_base_load_af  = ee_load_af;
    wire        la_base_store_af = ee_store_af;
    wire [63:0] la_base_lsu_addr = ee_lsu_addr;
`else
    wire        la_base_load_af  = load_access_fault_mem;
    wire        la_base_store_af = store_amo_access_fault_mem;
    wire [63:0] la_base_lsu_addr = mem_addr;
`endif
    wire        la_load_af   = la_base_load_af  | l2ack_load_af;
    wire        la_store_af  = la_base_store_af | l2ack_store_af;
    wire [63:0] la_lsu_addr  = l2ack_wdog_fault_q ? l2ack_wdog_addr_q : la_base_lsu_addr;
`endif // L2ACK_WDOG
`ifdef GIVEUP_FAULT_ALLPATHS
    // GIVEUP_FAULT_ALLPATHS: compose the give-up beacon ON TOP of the highest
    // existing fault tier (L2ACK_WDOG > NOPROG_WDOG > MMIO_HPTW_WDOG > plain), then
    // OR in the sticky give-up injection + override stval with the give-up address.
`ifdef L2ACK_WDOG
    wire        gaf_b_load_af  = la_load_af;
    wire        gaf_b_store_af = la_store_af;
    wire [63:0] gaf_b_lsu_addr = la_lsu_addr;
`elsif NOPROG_WDOG
    wire        gaf_b_load_af  = np_load_af;
    wire        gaf_b_store_af = np_store_af;
    wire [63:0] gaf_b_lsu_addr = np_lsu_addr;
`elsif MMIO_HPTW_WDOG
    wire        gaf_b_load_af  = ee_load_af;
    wire        gaf_b_store_af = ee_store_af;
    wire [63:0] gaf_b_lsu_addr = ee_lsu_addr;
`else
    wire        gaf_b_load_af  = load_access_fault_mem;
    wire        gaf_b_store_af = store_amo_access_fault_mem;
    wire [63:0] gaf_b_lsu_addr = mem_addr;
`endif
    wire        gaf_final_load_af  = gaf_b_load_af  | gaf_load_inj;
    wire        gaf_final_store_af = gaf_b_store_af | gaf_store_inj;
    wire [63:0] gaf_final_lsu_addr = giveup_fault_q ? giveup_addr_q : gaf_b_lsu_addr;
`endif // GIVEUP_FAULT_ALLPATHS
    exception_encoder exception_encoder_inst (
        .ecall                   (ecall_mem),
        .ebreak                  (ebreak_inst_mem),
        .inst_addr_malign        (inst_addr_malign_mem),
`ifdef NOPROG_WDOG
        .inst_access_fault       (np_instr_af),
`else
        .inst_access_fault       (inst_access_fault_mem | instr_af_mem), // | instr_af_mem),
`endif
        .load_addr_malign        (load_addr_malign_mem),
`ifdef GIVEUP_FAULT_ALLPATHS
        .load_access_fault       (gaf_final_load_af),
`elsif L2ACK_WDOG
        .load_access_fault       (la_load_af),
`elsif NOPROG_WDOG
        .load_access_fault       (np_load_af),
`elsif MMIO_HPTW_WDOG
        .load_access_fault       (ee_load_af),
`else
        .load_access_fault       (load_access_fault_mem), // | LSULoadAccessFaultM),
`endif
        .store_amo_addr_malign   (store_amo_addr_malign_mem),
`ifdef GIVEUP_FAULT_ALLPATHS
        .store_amo_access_fault  (gaf_final_store_af),
`elsif L2ACK_WDOG
        .store_amo_access_fault  (la_store_af),
`elsif NOPROG_WDOG
        .store_amo_access_fault  (np_store_af),
`elsif MMIO_HPTW_WDOG
        .store_amo_access_fault  (ee_store_af),
`else
        .store_amo_access_fault  (store_amo_access_fault_mem), // | LSUStoreAmoAccessFaultM),
`endif
        .illegal_inst            (illegal_inst_mem),
`ifdef NOPROG_WDOG
        .faulting_inst_addr      (np_inst_addr),
`else
        .faulting_inst_addr      (inst_addr_malign_mem ? pc_jump_mem : current_pc_mem),
`endif
        // Use the pipeline-register virtual address (mem_addr) for mtval/stval.
        // The RISC-V spec requires the virtual faulting address. mem_addr_mem (physical)
        // and mem_addr_mem_virt (LSU queue output) are both 0 when the misalignment
        // exception fires; mem_addr is valid immediately at the MEM stage.
        // MMIO_HPTW_WDOG overrides this with the stuck MMIO PA / walk VA.
`ifdef GIVEUP_FAULT_ALLPATHS
        .faulting_lsu_addr       (gaf_final_lsu_addr),
`elsif L2ACK_WDOG
        .faulting_lsu_addr       (la_lsu_addr),
`elsif NOPROG_WDOG
        .faulting_lsu_addr       (np_lsu_addr),
`elsif MMIO_HPTW_WDOG
        .faulting_lsu_addr       (ee_lsu_addr),
`else
        .faulting_lsu_addr       (mem_addr),
`endif
        .faulting_instr          (inst_mem),
        .exception_o             (exception_mem),
        .exception_code_o        (e_code_mem[4:0]),
        .mtval_value_o           (mtval), // why mtval and stval? they are same ... change to tval?
        .stval_value_o           (stval),
        .current_priv_mode       (current_priv_mode)
        // TO BE ADDED with MMU ------------------
        ,.instr_page_fault        (instr_pf_mem), //instr_pf_mem),
        // FIX (2026-06-15): data load/store page faults were hard-wired to 1'b0,
        // so the core could NEVER take a data page fault — an invalid/illegal PTE
        // on a load/store fell through to a PMA access fault (mcause 5/7) instead
        // of a page fault (mcause 13/15). On silicon this turned the kernel's
        // get_page_from_freelist bad-pointer access into a non-delegated access
        // fault (OpenSBI medeleg lacks bit 5/7) that wedged in M-mode instead of a
        // delegated page fault that the kernel would oops on. LSULoad/StoreAmoPageFaultM
        // are the dmmu TLBPageFault outputs (combinational at MEM, mirror of the
        // LSULoad/StoreAmoAccessFaultM wiring) and are naturally 0 when satp=Bare or
        // in M-mode (Translate=0). Reproduced + verified by hptw_invalid_pte_fault.S.
`ifdef DPRECHECK_FIX
`ifdef ATOMIC_MISALIGN_AF
        // a misaligned LR/SC/AMO access fault outranks the page fault (see ATOMIC_MISALIGN_AF)
        .load_page_fault         (lpf_mem_eff & ~atomic_malign_mem),
        .store_amo_page_fault    (spf_mem_eff & ~atomic_malign_mem)
`else
        .load_page_fault         (lpf_mem_eff),
        .store_amo_page_fault    (spf_mem_eff)
`endif
`else
        .load_page_fault         (LSULoadPageFaultM),
        .store_amo_page_fault    (LSUStoreAmoPageFaultM)
`endif
    );


    // ============================================
    //                   CSR FILE
    // ============================================


    logic [1:0] csr_cmd_mem;
    logic [63:0] csr_wdata_mem;
    logic [63:0] csr_rdata_mem;
    // logic [63:0] cinst_pc;
    assign csr_cmd_mem = fun3_mem[1:0];
    assign csr_wdata_mem = fun3_mem[2] ? imm_mem : reg_rdata1_mem; 
    assign trap_mret = commit_trap_mret;
    assign trap_sret = commit_trap_sret;

    always_comb begin
        if(inst_valid_mem)                          cinst_pc = current_pc_mem;
        else if(inst_valid_exe)                     cinst_pc = current_pc_exe;
        else if(inst_valid_id)                      cinst_pc = current_pc_id;
        else if(inst_valid_if2 & ~if_id_reg_clr_ff) cinst_pc = current_pc_if2;
        else                                        cinst_pc = current_pc_if1;
    end

`ifdef INT_BOUNDARY_GATE
    // AUDIT-FIX INT1/INT2 (cvw trap.sv:69-70): an interrupt may only be taken at an
    // instruction boundary, with no in-flight committed bus op preempted.
    //   InterruptM = |ValidIntsM & InstrValidM & ~Committed   (CVW)
    // Boundary  = rob_head_commit (ROB head valid & retiring this cycle) — the OOO-
    //             commit equivalent of CVW InstrValidM. When it is high,
    //             commit_exception_pc (= csr_file.cinst_pc) is the committing head's
    //             PC, so mepc/sepc latch the correct interrupted-instruction PC
    //             instead of the `0` default (rob.sv:416) when the head is not
    //             retiring. This is CVA6's "attach the interrupt to the committing
    //             instruction" contract.
    //   ~Committed = the head's committed bus operation has drained. atomic_unit_stall
    //             already folds (hptw_stall | hptw_pipeline_stall) | uncached_stall
    //             (= UC FSM busy, data_path.sv:3363) | sfence_drain_stall, i.e. an
    //             in-flight HPTW walk OR an in-flight uncached MMIO beat already keeps
    //             it high — so an interrupt cannot preempt a partially-processed memory
    //             request (CVW: "so MEPC isn't chosen so as to rerun the same instr
    //             twice"). We additionally require the committed-store queue to be
    //             globally visible (~lsu_store_drained) where that signal exists, so a
    //             just-committed store isn't double-issued by a mid-flight ROB reset.
    // NOTE/ASSUMPTION: the interrupt is delivered on the same edge the head retires
    //   and inherits that instruction's PC. The synchronous-exception path is left
    //   unchanged (it is already ROB-commit-gated via commit_exception/_pc).
`ifdef HPTW_STORE_ORDER_FIX
    wire int_store_busy = ~lsu_store_drained;
`elsif SFENCE_DRAIN_FIX
    wire int_store_busy = ~lsu_store_drained;
`else
    wire int_store_busy = 1'b0;
`endif
    wire int_committed_busy = atomic_unit_stall | int_store_busy;
    wire int_boundary_ok    = rob_head_commit & ~int_committed_busy;
`endif

    logic dbg_csr_write;
    assign dbg_csr_write = dbg_ar_en & dbg_ar_wr &
                           (dbg_ar_ad< 32'h1000);

    // exception_inflight: set when an exception is detected in MEM (exception_mem=1),
    // cleared when trap commits (trap_flush). While set, suppress csr_en to prevent
    // wrong-path instructions still flowing through EXE->MEM from writing CSR state.
    logic exception_inflight;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            exception_inflight <= 1'b0;
        // SILICON FIX (2026-06-13): the old clear was `trap`-ONLY, so a
        // non-committing exception_mem (speculative/wrong-path instr, or a
        // pipeline bubble during DM-resume) latched exception_inflight HIGH
        // forever -> csr_en suppressed -> EVERY csrw a no-op on silicon
        // (confirmed: a committed ECALL trap cleared it and csrw came back).
        // Fix: also clear on dbg_ret (a debug RESUME must not carry stale state),
        // and only SET for a VALID excepting instr (inst_valid_mem) so a
        // bubble/wrong-path exception_mem can no longer stick it.
        else if (trap || dbg_ret)               // committing trap OR debug-resume flush
            exception_inflight <= 1'b0;
        else if (exception_mem & inst_valid_mem) // set only for a real, valid exception
            exception_inflight <= 1'b1;
    end

    // csr_file csr_file_inst (

    //     .clk             (clk           ),
    //     .reset_n         (reset_n       ),
    //     .exe_mem_reg_en  (exe_mem_reg_en),
    //     .exe_mem_reg_clr (exe_mem_reg_clr),
    //     .dont_trap       (dont_trap     ),
    //     .csr_en          (core_halted ? dbg_csr_write   : csr_en_mem    ),
    //     .csr_cmd         (core_halted ? 2'b01           : csr_cmd_mem   ), // read and write csr through the debug
    //     .csr_addr        (core_halted ? dbg_ar_ad[11:0] : csr_addr_mem  ),
    //     .csr_wdata       (core_halted ? dbg_ar_do       : csr_wdata_mem ),
    //     .csr_rdata       (csr_rdata_mem ),
    //     .cinst_pc        (commit_exception_pc),
    //     .exception_i     (commit_exception),
    //     .e_code          (commit_exception_code),
    //     .timer_irq       (timer_irq     ),
    //     .external_irq    (external_irq  ), 
    //     .trap            (trap          ),
    //     .mtvec           (tvec          ),
    //     .mepc            (trap_return_pc),
    //     .misa            (misa_csr_reg),
    //     .trap_cause      (trap_cause    ),
    //     .trap_ret        (trap_ret & ~dont_trap)
    // );

    // trap_ret should now be trap_mret and trap_sret (or OR of trap_mret and trap_sret)
    csr_file csr_file_inst (
`ifdef DBG_CSR_READ
        .dbg_csr_addr_i     (dbg_csr_addr_i),
        .dbg_csr_rdata_o    (dbg_csr_rdata_o),
`endif
        .clk             (clk           ),
        .reset_n         (reset_n       ),
        .exe_mem_reg_en  (exe_mem_reg_en),
        .exe_mem_reg_clr (exe_mem_reg_clr),
        .dont_trap       (dont_trap     ),
        .csr_en          (core_halted ? dbg_csr_write   : (csr_en_mem & mem_wb_reg_en & ~exception_inflight)),
        .csr_cmd         (core_halted ? 2'b01           : csr_cmd_mem   ), // read and write csr through the debug
        .csr_addr        (core_halted ? dbg_ar_ad[11:0] : csr_addr_mem  ),
`ifdef FAULTWITNESS
        .fault_witness_i(fault_witness),
`ifdef PCWITNESS
        .pcwit_trig_o   (pcwit_trig_w),
`ifdef LDSLOT
        // LDSLOT repurposes the idle PCWITNESS result CSRs for the load-side witness
`ifdef LDDATA
        // CYCLE 30: full 64-bit data on both sides + the memory-vs-writeback subdivision
        .pcwit_v0_i     (d_cmt_q),                                   // 0x7C9 committed value
        .pcwit_v1_i     (d_lsu_q),                                   // 0x7CA memory-system value
        .pcwit_v2_i     ({d_hits_q, d_bad_q, d_lsucmt_q, 16'd0}),    // 0x7CB counts
`else
        .pcwit_v0_i     ({ld_exe_q, ld_addr_q, ld_ctl_q, 9'd0}),
        .pcwit_v1_i     ({st_addr_q2, ld_hits_q, ld_bad_q, lddat_bad_q, 1'd0}),
        .pcwit_v2_i     ({ld_data_q, st_data_q}),
`endif
`else
        .pcwit_v0_i     (pcwit_v0_w),
        .pcwit_v1_i     (pcwit_v1_w),
        .pcwit_v2_i     (pcwit_v2_w),
`endif
        .pcwit_cnt_i    (pcwit_cnt_w),
        .pcwit_bad_i    (pcwit_bad_w),
        .pcwit_badi_i   (pcwit_badi_w),
`endif
`ifdef STWATCH
        .stw_addr_o     (stw_addr_w),
`ifdef LDDATA
        .stw_pc_i       ({d_ldea_q, d_stea_q, d_ldexe_q[17:0]}),   // 0x7D1 addresses
        .stw_data_i     (d_st_q),                                  // 0x7D2 store data (64)
`elsif MEMSLOT
        // 0x7D1: this instruction's OWN EXE base, its OWN MEM base, its OWN control state
        .stw_pc_i       ({ms_exe_q, ms_base_q, ms_ctl_q, 9'd0}),
        // 0x7D2: this instruction's OWN address + positive control + defect count
        .stw_data_i     ({9'd0, ms_addr_q, ms_hits_q, ms_bad_q}),
`elsif TRIATTR
        // 0x7D1: the two EA-DERIVED bases (from alu_result_mem) + the attribution triple
        .stw_pc_i       ({bcmp_a_q[22:0], bcmp_b_q[22:0],
                          tri_exe_rid_q, tri_mem_rid_q, tri_cmt_rid_q, 3'd0}),
        // 0x7D2: MEM-cycle ADDRESS + EXE base + ID base (low 18b is ample to discriminate)
        .stw_data_i     ({tri_alu_q, tri_exe_q, memctx_id_q[17:0]}),
`elsif TRIPOINT
        .stw_pc_i       ({32'd0, memctx_id_q}),      // 0x7D1: ID controls + ID base value
        .stw_data_i     ({41'd0, tri_exe_q}),        // 0x7D2: EXE-stage base value (low 23b)
`elsif MEMCTX
        .stw_pc_i       ({32'd0, memctx_id_q}),  // 0x7D1: ID-STAGE controls of the failing store
        .stw_data_i     (stw_data_q),            // (was unconnected — PINMISSING suppressed)
`elsif BASECMP
        .stw_pc_i       (bcmp_a_q),    // 0x7D1: first mismatching base_A (known-good store)
        .stw_data_i     (bcmp_b_q),   // 0x7D2: first mismatching base_B (failing store)
`elsif EAW2
        .stw_pc_i       (eaw2_st_q),   // 0x7D1: STORE EA (promote-at-commit)
        .stw_data_i     (eaw2_ld_q),   // 0x7D2: LOAD  EA (promote-at-commit)
`elsif EAWITNESS
        .stw_pc_i       (eaw_r1_q),    // 0x7D1 REPURPOSED: reg_rdata1_mem at the armed store
        .stw_data_i     (eaw_alu_q),   // 0x7D2 REPURPOSED: alu_result_mem (the EA)
`else
        .stw_pc_i       (stw_pc_q),
        .stw_data_i     (stw_data_q),
`endif
        .stw_cnt_i      ({stw_all_q, stw_hit_q}),
`ifdef FWDSEL_WITNESS
        .fwdsel_i       (fws_prom_q),
`endif
`ifdef WAYCMP
        // 0x7C7: STORE-write way vs LOAD-read way for the same set, instance-bound.
        .stw_caddr_i    ({wc_stway_q, wc_ldway_q, wc_stset_q, wc_ldset_q,
                          wc_nst_q, wc_nld_q, wc_bad_q, wc_hits_q,
                          wc_sthit_q, wc_ldhit_q, 6'b0}),
`elsif L1WCAP
        // 0x7C7: the FIRST L1 data-RAM write after the armed store presents at MEM.
        .stw_caddr_i    ({lw_set_q, lw_data_q, lw_lane_q, lw_nwe_q, lw_seen_q, lw_bad_q, lw_hits_q, 3'b0}),
`elsif BASECMP2
        // 0x7C7: the failing STORE's base vs the faulting LOAD's base, SAME iteration,
        // paired by in-order commit. width = 24+24+4+4+4+4 = 64 EXACTLY.
        .stw_caddr_i    ({b2_st_q, b2_ld_q, b2_nst_q, b2_nld_q, b2_bad_q, b2_hits_q}),
`elsif STQOUT
        // 0x7C7: the COMMITTED-QUEUE view — did this rob_id leave the queue, with what
        // BYTE SELECT, and nseen as the mandatory positive control.
        // width = 23+16+8+7+4+3+3 = 64 EXACTLY.
        .stw_caddr_i    ({sq_addr_q, sq_data_q, sq_bsel_q, sq_why_q, sq_nseen_q, sq_bad_q, sq_hits_q}),
`elsif STPRES
        // 0x7C7: FIRST vs LAST valid MEM presentation (a store presents ~3x), the data,
        // and npres as the mandatory positive control. width = 19+19+16+4+3+3 = 64.
        .stw_caddr_i    ({sp_first_q, sp_last_q, sp_data_q, sp_npres_q, sp_bad_q, sp_hits_q}),
`elsif AGUCAP
        // 0x7C7: base at EXE, the ALU-computed address, and the address at the memory port —
        // all three for the SAME rob_id in ONE boot. width = 19+19+19+3+4 = 64 EXACTLY.
        .stw_caddr_i    ({ag_base_q, ag_cbase_q, ag_mem_q, ag_agu_q, ag_port_q, ag_bad_q, ag_hits_q}),
`elsif IDSTAB
        // 0x7C7: FIRST vs LAST ID-stage operand (+source, +dwell, +the rst_rs1_valid ROUTE
        // selector on both cycles — a 1->0 flip means the operand switched from the register
        // file to the UNGUARDED rob_rs1_data read at data_path.sv:2880).
        // width = 26+26+4+1+1+3+3 = 64 EXACTLY.
        .stw_caddr_i    ({is_first_q, is_last_q, is_cnt_q, is_rstvf_q, is_rstv_q, is_bad_q, is_hits_q}),
`elsif IDXFER
        // 0x7C7: the ID value, the transfer control state, and what actually reached EXE
        .stw_caddr_i    ({ix_idv_q, ix_ctl_q, ix_exev_q, ix_bad_q, ix_hits_q}),
`elsif EXECAP
        // 0x7C7: the store's OWN EXE base and OWN issued address + counts
        .stw_caddr_i    ({ec_exe_q, ec_alu_q, ec_bad_q, ec_hits_q}),
`elsif RS1SRC
        // 0x7C7: rs1 SOURCE+VALUE at ID for the failing store and the control store
        .stw_caddr_i    ({rs1_st_q, rs1_ct_q}),
`elsif TRIADDR
        // 0x7C7: three addresses from ONE call — two agree, the odd one out is corrupted
        .stw_caddr_i    ({ta_ld_q, ta_st_q, ta_ct_q, 1'b0}),
`elsif STMATCH
        // 0x7C7: did a store to the LOAD'S OWN ADDRESS ever commit, and with what data?
        // width = 1+7+32+8+16 = 64 EXACTLY (checked: a short concat right-aligns and shifts
        // every field — that bug produced a false ld_bsel=0x00 in cycle 31).
        .stw_caddr_i    ({stm_found_q, 7'd0, stm_hitdata_q, stm_seen_q, stm_ldea_q}),
`elsif FWDCAP
        // 0x7C7: WHICH SOURCE fed the failing load + the byte-selects + counts
        .stw_caddr_i    ({f_hit_q, 7'd0, f_bsel_q, f_ldbsel_q, f_hits_q, f_nofwd_q}),
`elsif TRIATTR
        // 0x7C7: MEM base + the 9 control bits at the MEM cycle + {pairs, mismatches}
        .stw_caddr_i    ({tri_mem_q, tri_ctl_q, bcmp_pairs, bcmp_bad}),
`elsif TRIPOINT
        .stw_caddr_i    ({tri_mem_q, 9'd0, bcmp_pairs, bcmp_bad}),  // 0x7C7: MEM base + {pairs,mism}
`elsif MEMCTX
        .stw_caddr_i    ({memctx_q, bcmp_pairs, bcmp_bad}),  // 0x7C7: MEM-instant ctx + {pairs,mism}
`elsif BADCTX
        .stw_caddr_i    ({badctx_q[63:32], bcmp_pairs, bcmp_bad}),  // 0x7C7: ctx + {pairs,mism}
`elsif BASECMP
        .stw_caddr_i    ({bcmp_pairs, bcmp_bad, 32'd0}),  // 0x7C7: {pairs, mismatches}
`elsif EAW2
        .stw_caddr_i    ({eaw2_st_n, eaw2_ld_n, 32'd0}),  // 0x7C7: both positive controls
`elsif EAWITNESS
        .stw_caddr_i    (eaw_imm_q),   // 0x7C7 REPURPOSED: imm_mem
`elsif STWATCH_CADDR
        .stw_caddr_i    (stw_caddr_q),
`endif
`ifdef STQTRACE
        .bp_pc_i        (stq_enq_addr_w),   // 0x7D4 REPURPOSED: last tagged ENQUEUED addr
        .bp_data_i      (stq_iss_addr_w),   // 0x7D5 REPURPOSED: last tagged ISSUED addr
`else
        .bp_pc_i        (bp_pc_q),
        .bp_data_i      (bp_data_q),
`endif
`ifdef STQTRACE
        .bp_info_i      (stq_info_w),    // 0x7D6 REPURPOSED: {enq_cnt, mov_cnt, iss_cnt, 0}
`elsif FWDSEL2_WITNESS
        .bp_info_i      (fws2_prom_q),   // 0x7D6 REPURPOSED: EXE-side operand witness
`else
        .bp_info_i      ({bp_addr_q[31:0], bp_cnt_q[15:0], 15'b0, bp_valid_q}),
`endif
        .bp_val_o       (bp_val_w),
`endif
`endif
`ifdef ROBSTALL_CLASS
        .rob_stall_code_i(rob_stall_code),
        .rob_stall_pc_i(rob_stall_pc),
        .rob_stall_info_i(rob_stall_info),
        .rob_stall_lsu_i(rob_stall_lsu_q),
        .rob_disc_i(rob_disc),
`endif
`ifdef ROBSTALL_WHY
        .st_blk_why_i(st_blk_why),
`endif
        .csr_wdata       (core_halted ? dbg_ar_do       : csr_wdata_mem ),
        .csr_rdata       (csr_rdata_mem ),
        .cinst_pc        (commit_exception_pc      ),
`ifdef DFAULT_DEFER_EPC
        .dfault_epc_valid(dfault_epc_valid_w       ),
        .dfault_epc      (dfault_pc_q              ),
`endif
        .exception_i     (commit_exception         ),
        .e_code          (commit_exception_code    ),
`ifdef INT_BOUNDARY_GATE
        .int_boundary_ok (int_boundary_ok          ), // AUDIT-FIX INT1/INT2/INT4
`ifdef EPC_INT_NEXT
        .commit_next_pc_i(commit_next_pc           ), // epc on INTERRUPT: redirect target ...
        .commit_pc_select_i(commit_pc_select        ), // ... only when the retiring instr redirected
`endif
`endif
        .irq_timer       (timer_irq),
        .mtime_i         (mtime_i),
`ifdef GIVEUP_DETECT
        // 0xFC0: [7:4]=D max-retry, [3]=0, [2]=D wdog-fired-ever(#1 armed?), [1]=I giveup, [0]=D giveup
        .giveup_ever_i   ({dcache_retry_max_q, 1'b0, dcache_wdog_ever_q, icache_giveup_ever_q, dcache_giveup_ever_q}),
`endif
        .m_external_irq  (m_external_irq),
        .s_external_irq  (s_external_irq),
        .priv_lvl        (current_priv_mode),
        .trap            (trap          ),
        .tvec            (tvec          ),
        .epc             (trap_return_pc), // EPC: Exception Program Counter
        .trap_cause      (trap_cause    ),
`ifdef INT_BOUNDARY_GATE
        .is_interrupt_o  (is_interrupt_w), // AUDIT-FIX INT4
`endif
        .trap_mret       (trap_mret & ~dont_trap),
        .trap_sret       (trap_sret & ~dont_trap),
        .trap_mret_mem   (trap_mret_mem),
        .trap_sret_mem   (trap_sret_mem),
        .mtval_i         (commit_mtval),
`ifdef DPRECHECK_FIX
        // stval from the ROB-captured value (same as mtval), not the encoder's combinational output
        // at trap time — that sampled whatever sat in MEM when the trap was finally taken.
        .stval_i         (commit_mtval),
`else
        .stval_i         (stval),
`endif
        .illegal_access  (csr_illegal_access),
        .msip_out        (msip_out),
        .csr_inst        (csr_inst_mem),
`ifdef ZICNTR_M
        .instret_inc_i   (commit_reg),
`endif
        .misa            (misa_csr_reg)
        // TO BE ADDED with MMU --------------------
        ,.SATP_REGW       (SATP_REGW), 
        .STATUS_MXR      (STATUS_MXR),
        .STATUS_SUM      (STATUS_SUM),
`ifdef SYS_TW_TVM_TRAP
        .STATUS_TW       (STATUS_TW),
`ifdef XRET_PRIV_ILLEGAL
        .STATUS_TSR      (STATUS_TSR),
`endif
`ifdef WFI_WAIT
        .wfi_wake_o      (wfi_wake),
`endif
        .STATUS_TVM      (STATUS_TVM),
`endif
        .STATUS_MPRV     (STATUS_MPRV),
        .STATUS_MPP      (STATUS_MPP), 
`ifdef SRET_PRIV_FETCH
        .STATUS_SPP      (STATUS_SPP),
`endif
        .ENVCFG_PBMTE    (ENVCFG_PBMTE),   
        .ENVCFG_ADUE     (ENVCFG_ADUE),
        .PMPCFG_ARRAY_REGW(PMPCFG_ARRAY_REGW), 
        .PMPADDR_ARRAY_REGW(PMPADDR_ARRAY_REGW)
    );

    assign dbg_csr_result = csr_rdata_mem;

    `ifdef SIM_DEBUG
    // DEBUG: track CSR writes (mscratch = 0x340)
    always @(posedge clk) begin
        if (csr_en_mem & mem_wb_reg_en & ~core_halted & (csr_addr_mem == 12'h340))
            $display("CSR_DBG cyc=%0d: WRITE mscratch wdata=%h rdata=%h pc=%h inst_valid=%b", dp_cyc, csr_wdata_mem, csr_rdata_mem, current_pc_mem, inst_valid_mem);
        if (trap)
            $display("CSR_DBG cyc=%0d: TRAP pc=%h trap_pc=%h", dp_cyc, commit_exception_pc, tvec);
    end
    `endif

    // selecting result in the memory stage
    // it can be used in the exe, incase it's needed 

    logic alu_to_reg_mem;
    logic [63:0] mem_result_mux_1_o;
    assign alu_to_reg_mem = ~( jump_mem | lui_mem | csr_inst_mem);
    one_hot_mux4x1 #(
        .n(64)
    ) mem_stage_result_sel_mux (
        .sel({csr_inst_mem,lui_mem, jump_mem, alu_to_reg_mem}),
        .in0(alu_result_mem),
        .in1(pc_plus_4_mem),
        .in2(imm_mem),
        .in3(csr_rdata_mem),
        .out_(mem_result_mux_1_o)
    );

    // mul_result now writes directly to ROB, no longer goes through MEM stage
    assign result_mem     = is_atomic_mem   ? 64'b0 : mem_result_mux_1_o; // tied to 0 for AMOs
    assign rd_mem         = exe_mem_bus_o.rd;
    assign reg_write_mem  = reg_write_mem_;
    
    assign current_pc_mem = current_pc_mem_;
    assign inst_valid_mem = exe_mem_bus_o.inst_valid;
    assign inst_mem       = exe_mem_bus_o.inst;

    // ============================================================
    // PC_PROBE (2026-06-13): registered shadow of the committed-PC / redirect
    // control state, mark_debug'd so the PC-probe ILA can answer whether, under
    // free-run, committed PC stays in the loop or ESCAPES — and via which
    // redirect (branch/jump pc_sel vs trap). Real flops => survive P&R intact.
    // Sampled every core_clk. TEMPORARY (TEMPORARY_FPGA_CHANGES.md): remove the
    // ILA_PCPROBE block before a production bitstream.
`ifdef ILA_UNCSTORE
 `define PCDBG 
`else
 `define PCDBG
`endif
    `PCDBG logic [63:0] pcprobe_pc_mem_q;      // committed PC at MEM (what runs)
    `PCDBG logic [63:0] pcprobe_next_pc_q;     // redirect target chosen this cycle
    `PCDBG logic [63:0] pcprobe_pc_jump_q;     // branch/jump target (pc_jump_mem)
    `PCDBG logic        pcprobe_ivalid_mem_q;  // inst_valid_mem
    `PCDBG logic        pcprobe_pc_sel_q;      // pc_sel_mem (UNGATED branch/jump-taken)
    `PCDBG logic        pcprobe_branch_mem_q;  // branch in MEM
    `PCDBG logic        pcprobe_jump_mem_q;    // jump in MEM
    `PCDBG logic        pcprobe_trap_q;        // trap redirect
    `PCDBG logic        pcprobe_dbg_ret_q;     // debug-resume redirect
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            pcprobe_pc_mem_q     <= 64'd0;
            pcprobe_next_pc_q    <= 64'd0;
            pcprobe_pc_jump_q    <= 64'd0;
            pcprobe_ivalid_mem_q <= 1'b0;
            pcprobe_pc_sel_q     <= 1'b0;
            pcprobe_branch_mem_q <= 1'b0;
            pcprobe_jump_mem_q   <= 1'b0;
            pcprobe_trap_q       <= 1'b0;
            pcprobe_dbg_ret_q    <= 1'b0;
        end else begin
            pcprobe_pc_mem_q     <= current_pc_mem;
            pcprobe_next_pc_q    <= next_pc_if1;
            pcprobe_pc_jump_q    <= pc_jump_mem;
            pcprobe_ivalid_mem_q <= inst_valid_mem;
            pcprobe_pc_sel_q     <= pc_sel_mem;
            pcprobe_branch_mem_q <= branch_mem;
            pcprobe_jump_mem_q   <= jump_mem;
            pcprobe_trap_q       <= trap;
            pcprobe_dbg_ret_q    <= dbg_ret;
        end
    end
    // ============================================================

    // ============================================================
    // ILA-WANDER companion block (TEMPORARY — TEMPORARY_FPGA_CHANGES.md).
    // Diagnoses the silicon CONTROL-FLOW WANDER after the D-side __set_fixmap
    // fix: PC leaves the wedge (0x...80008296) and creeps through UNMAPPED VA
    // 0xffffffffe0000000 (scause=0x0d load-page-fault, regs frozen). This block
    // is PURE OBSERVATION — every signal is sampled into a mark_debug'd register
    // on core_clk. NO logic change. Remove this block + restore the .ila_bak
    // before a production bitstream.
    //
    // Three hypotheses it discriminates:
    //   (1) trap delivered to a CORRUPTED vector: watch dbg_w_trap rise, then
    //       compare dbg_w_next_pc (the redirect target driven to the PC) vs
    //       dbg_w_trap_pc (the stvec/mtvec mux output). They should be equal &
    //       == 0x809b1a48; a mismatch / 0xe0000000 = corrupted trap vector.
    //   (2) corrupted FETCH after the ld: watch dbg_w_fetch_va (corrected_pc_if1)
    //       and dbg_w_fetch_pa (current_pc_if, the ITLB-translated fetch PA) walk
    //       into 0xe0000000 with dbg_w_itlb_miss / dbg_w_sel_hptw context.
    //   (3) ROB/commit PC corruption: watch dbg_w_commit_pc (commit_exception_pc,
    //       the ROB-head PC at commit/trap) vs dbg_w_pc_mem.
    // The ld fault path: dbg_w_ld_va (mem_addr_mem_virt) + dbg_w_dtlb_miss +
    // dbg_w_load_pf + dbg_w_ecode (scause being written).
    //
    // Addresses are captured as {high tag, low 32b}: the wedge VA's low half is
    // 0x80008296, the wander VA is 0xffffffff_e0000000 (low half 0xe0000000),
    // and stvec is 0x809b1a48 — all distinguishable in the low 32 bits, with the
    // *_hi nibble giving the sign-extension / 0xffffffff_ vs 0x0_ context.
    (* mark_debug = "true" *) reg [31:0] dbg_w_fetch_va_lo;   // corrected_pc_if1[31:0]  (IF fetch VA)
    (* mark_debug = "true" *) reg [3:0]  dbg_w_fetch_va_hi;   // corrected_pc_if1[35:32]
    (* mark_debug = "true" *) reg [31:0] dbg_w_fetch_pa_lo;   // current_pc_if[31:0]     (ITLB-translated fetch PA)
    (* mark_debug = "true" *) reg [31:0] dbg_w_next_pc_lo;    // next_pc_if1[31:0]        (redirect target -> PC)
    (* mark_debug = "true" *) reg [3:0]  dbg_w_next_pc_hi;    // next_pc_if1[35:32]
    (* mark_debug = "true" *) reg [31:0] dbg_w_trap_pc_lo;    // trap_pc[31:0]            (stvec/mtvec mux output)
    (* mark_debug = "true" *) reg [31:0] dbg_w_pc_mem_lo;     // current_pc_mem[31:0]     (PC running at MEM)
    (* mark_debug = "true" *) reg [31:0] dbg_w_commit_pc_lo;  // commit_exception_pc[31:0](ROB-head PC @ commit/trap)
    (* mark_debug = "true" *) reg [31:0] dbg_w_ld_va_lo;      // mem_addr_mem_virt[31:0]   (the faulting ld data VA)
    (* mark_debug = "true" *) reg [3:0]  dbg_w_ld_va_hi;      // mem_addr_mem_virt[35:32]
    (* mark_debug = "true" *) reg [5:0]  dbg_w_ecode;         // e_code_mem (scause being written on trap)
    (* mark_debug = "true" *) reg [1:0]  dbg_w_priv;          // current_priv_mode
    (* mark_debug = "true" *) reg        dbg_w_trap;          // trap (commit-time redirect to vector)
    (* mark_debug = "true" *) reg        dbg_w_trap_ret;      // trap_ret_mem (mret/sret redirect)
    (* mark_debug = "true" *) reg        dbg_w_exc_mem;       // exception_mem (MEM-stage exception detected)
    (* mark_debug = "true" *) reg        dbg_w_ivalid_mem;    // inst_valid_mem (commit/exec valid)
    (* mark_debug = "true" *) reg        dbg_w_pc_sel_mem;    // pc_sel_mem (branch/jump-taken redirect)
    (* mark_debug = "true" *) reg        dbg_w_itlb_miss;     // ITLBMissF (I-side TLB miss -> fetch walk)
    (* mark_debug = "true" *) reg        dbg_w_dtlb_miss;     // DTLBMissM (D-side TLB miss)
    (* mark_debug = "true" *) reg        dbg_w_sel_hptw;      // sel_hptw (HPTW owns the bus)
    (* mark_debug = "true" *) reg        dbg_w_load_pf;       // LSULoadPageFaultM (load page-fault)
    (* mark_debug = "true" *) reg        dbg_w_load_af;       // LSULoadAccessFaultM (load access-fault)
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dbg_w_fetch_va_lo  <= 32'd0;
            dbg_w_fetch_va_hi  <= 4'd0;
            dbg_w_fetch_pa_lo  <= 32'd0;
            dbg_w_next_pc_lo   <= 32'd0;
            dbg_w_next_pc_hi   <= 4'd0;
            dbg_w_trap_pc_lo   <= 32'd0;
            dbg_w_pc_mem_lo    <= 32'd0;
            dbg_w_commit_pc_lo <= 32'd0;
            dbg_w_ld_va_lo     <= 32'd0;
            dbg_w_ld_va_hi     <= 4'd0;
            dbg_w_ecode        <= 6'd0;
            dbg_w_priv         <= 2'd0;
            dbg_w_trap         <= 1'b0;
            dbg_w_trap_ret     <= 1'b0;
            dbg_w_exc_mem      <= 1'b0;
            dbg_w_ivalid_mem   <= 1'b0;
            dbg_w_pc_sel_mem   <= 1'b0;
            dbg_w_itlb_miss    <= 1'b0;
            dbg_w_dtlb_miss    <= 1'b0;
            dbg_w_sel_hptw     <= 1'b0;
            dbg_w_load_pf      <= 1'b0;
            dbg_w_load_af      <= 1'b0;
        end else begin
            dbg_w_fetch_va_lo  <= corrected_pc_if1[31:0];
            dbg_w_fetch_va_hi  <= corrected_pc_if1[35:32];
            dbg_w_fetch_pa_lo  <= current_pc_if[31:0];
            dbg_w_next_pc_lo   <= next_pc_if1[31:0];
            dbg_w_next_pc_hi   <= next_pc_if1[35:32];
            dbg_w_trap_pc_lo   <= trap_pc[31:0];
            dbg_w_pc_mem_lo    <= current_pc_mem[31:0];
            dbg_w_commit_pc_lo <= commit_exception_pc[31:0];
            dbg_w_ld_va_lo     <= mem_addr_mem_virt[31:0];
            dbg_w_ld_va_hi     <= mem_addr_mem_virt[35:32];
            dbg_w_ecode        <= e_code_mem;
            dbg_w_priv         <= current_priv_mode;
            dbg_w_trap         <= trap;
            dbg_w_trap_ret     <= trap_ret_mem;
            dbg_w_exc_mem      <= exception_mem;
            dbg_w_ivalid_mem   <= inst_valid_mem;
            dbg_w_pc_sel_mem   <= pc_sel_mem;
            dbg_w_itlb_miss    <= ITLBMissF;
            dbg_w_dtlb_miss    <= DTLBMissM;
            dbg_w_sel_hptw     <= sel_hptw;
            dbg_w_load_pf      <= LSULoadPageFaultM;
            dbg_w_load_af      <= LSULoadAccessFaultM;
        end
    end
    // ============================================================

    // ============================================================
    // ILA_AUIPC (2026-07-29, insurance die-PC ILA — TEMPORARY per TEMPORARY_FPGA_CHANGES.md)
    // PURE OBSERVATION: registered shadow of the EXECUTE + WRITEBACK path for the auipc-drop
    // triage. Paired with the fetch-read-return probes in cvw_icache_wrap.sv, this lets the
    // die-PC ILA discriminate WHERE a5 loses the auipc result:
    //   (a) fetched TORN     -> dbg_a_inst_if/inst_id show a wrong opcode at the auipc PC
    //                           (cross-check with the cvw_icache_wrap fetch-read-return probes);
    //   (b) executed wrong   -> dbg_a_result_exe (auipc ALU output) is wrong at dbg_a_pc_exe;
    //   (c) forward dropped  -> dbg_a_rdata1_exe (base forwarded into the dependent lw) is wrong;
    //   (d) writeback dropped-> dbg_a_commit_we/rd/data (the retire write into a5) is wrong/absent.
    // Sampled every core_clk; NO functional change. Removed by the preprocessor when ILA_AUIPC
    // is undefined => the fix-only / production build is byte-identical.
`ifdef ILA_AUIPC
    (* mark_debug = "true" *) reg [31:0] dbg_a_inst_if_q;     // inst_if (word fetched into decode; == inst_if_hold under IADU_FIX)
    (* mark_debug = "true" *) reg [31:0] dbg_a_inst_id_q;     // inst_id (decoded instruction word)
    (* mark_debug = "true" *) reg [31:0] dbg_a_inst_exe_q;    // inst_exe (EXE-stage instruction — pairs with result_exe)
    (* mark_debug = "true" *) reg        dbg_a_auipc_exe_q;   // auipc_exe (is_auipc in EXE — the U-type PC-relative add)
    (* mark_debug = "true" *) reg [31:0] dbg_a_pc_id_q;       // current_pc_id[31:0]  (decode PC)
    (* mark_debug = "true" *) reg [31:0] dbg_a_pc_exe_q;      // current_pc_exe[31:0] (EXE PC — the auipc PC)
    (* mark_debug = "true" *) reg [63:0] dbg_a_result_exe_q;  // result_exe (auipc ALU output in EXE)
    (* mark_debug = "true" *) reg [63:0] dbg_a_result_mem_q;  // result_mem (auipc result carried into MEM stage)
    (* mark_debug = "true" *) reg [63:0] dbg_a_rdata1_exe_q;  // reg_rdata1_exe (forwarded base into dependent lw)
    (* mark_debug = "true" *) reg        dbg_a_commit_we_q;   // commit_reg (retire reg-write enable)
    (* mark_debug = "true" *) reg [4:0]  dbg_a_commit_rd_q;   // commit_rd (retire destination — a5==15?)
    (* mark_debug = "true" *) reg [63:0] dbg_a_commit_data_q; // commit_data (value written into the regfile)
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dbg_a_inst_if_q     <= 32'd0;
            dbg_a_inst_id_q     <= 32'd0;
            dbg_a_inst_exe_q    <= 32'd0;
            dbg_a_auipc_exe_q   <= 1'b0;
            dbg_a_pc_id_q       <= 32'd0;
            dbg_a_pc_exe_q      <= 32'd0;
            dbg_a_result_exe_q  <= 64'd0;
            dbg_a_result_mem_q  <= 64'd0;
            dbg_a_rdata1_exe_q  <= 64'd0;
            dbg_a_commit_we_q   <= 1'b0;
            dbg_a_commit_rd_q   <= 5'd0;
            dbg_a_commit_data_q <= 64'd0;
        end else begin
            dbg_a_inst_if_q     <= inst_if;
            dbg_a_inst_id_q     <= inst_id;
            dbg_a_inst_exe_q    <= inst_exe;
            dbg_a_auipc_exe_q   <= auipc_exe;
            dbg_a_pc_id_q       <= current_pc_id[31:0];
            dbg_a_pc_exe_q      <= current_pc_exe[31:0];
            dbg_a_result_exe_q  <= result_exe;
            dbg_a_result_mem_q  <= result_mem;
            dbg_a_rdata1_exe_q  <= reg_rdata1_exe;
            dbg_a_commit_we_q   <= commit_reg;
            dbg_a_commit_rd_q   <= commit_rd;
            dbg_a_commit_data_q <= commit_data;
        end
    end
`endif
    // ============================================================

    // ============================================
    //            MEM-WB Pipeline Register
    // ============================================
    
    mem_wb_reg_t mem_wb_bus_i, mem_wb_bus_o;
    logic [63:0] alu_mem_result_wb;
    // mem_to_reg_wb already declared as output port
    logic mem_write_wb;

    assign mem_wb_bus_i = {
    // data signals 
    rd_mem, 
    result_mem,
    mem_rdata_mem,
    rob_id_mem,
    `ifdef pqc
        pqc_result_mem,
        is_montgomery_mem,
    `endif
    // control signals
    reg_write_mem,
    mem_to_reg_req_mem,
    mem_write_req_mem,
    inst_valid_mem,  // mul_ready no longer goes through WB stage
    is_atomic_mem, // Added is_atomic_mem
    mul_rd

    `ifdef tracer 
    ,pc_sel_mem,
    inst_mem, 
    rs1_mem, 
    rs2_mem, 
    reg_rdata1_mem,
    rdata2_frw_mem,
    current_pc_mem,
    mem_wdata_mem, 
    mem_addr_mem
    `endif
    
    };

    n_bit_reg_wclr #(
        .n($bits(mem_wb_reg_t))
    ) mem_wb_reg (
        .clk(clk),
        .reset_n(reset_n),
        .clear(mem_wb_reg_clr),  // Only clear on trap/halt, NOT on loads/atomics
        .wen(mem_wb_reg_en),
        .data_i(mem_wb_bus_i),
        .data_o(mem_wb_bus_o)
    );
    logic [4:0] rd_wb_;
    logic       reg_write_wb_;
    // data signals 
    assign rd_wb_                   = mem_wb_bus_o.rd; 
    assign result_wb                = mem_wb_bus_o.result;
    assign mem_rdata_wb             = mem_wb_bus_o.mem_rdata;
    `ifdef pqc 
        assign pqc_result_wb        = mem_wb_bus_o.pqc_result;
        assign is_montgomery_wb     = mem_wb_bus_o.is_montgomery;
    `endif
    
    // control signals
    assign reg_write_wb_            = mem_wb_bus_o.reg_write;
    assign mem_to_reg_wb            = mem_wb_bus_o.mem_to_reg;
    assign mem_write_wb             = mem_wb_bus_o.mem_write;
    assign inst_valid_wb            = mem_wb_bus_o.inst_valid;
    assign is_atomic_wb             = mem_wb_bus_o.is_atomic; // Added
    assign mul_rd_wb                = mem_wb_bus_o.mul_rd;
    assign rob_id_wb                = mem_wb_bus_o.rob_id;

    `ifdef tracer 
    assign pc_sel_wb                = mem_wb_bus_o.pc_sel;
    assign inst_wb                  = mem_wb_bus_o.inst;
    assign rs1_wb                   = mem_wb_bus_o.rs1;
    assign rs2_wb                   = mem_wb_bus_o.rs2;
    assign reg_rdata1_wb            = mem_wb_bus_o.reg_rdata1;
    assign reg_rdata2_wb            = mem_wb_bus_o.reg_rdata2;
    assign current_pc_wb            = mem_wb_bus_o.current_pc;
    assign mem_wdata_wb             = mem_wb_bus_o.mem_wdata;
    assign mem_addr_wb              = mem_wb_bus_o.mem_addr;
    `endif


    // ============================================
    //                Write Back Stage 
    // ============================================


    assign reg_wdata_wb =  
    `ifdef pqc
                          is_montgomery_wb ? pqc_result_wb: 
    `endif
                          result_wb; 
    assign rd_wb        = rd_wb_;
    assign reg_write_wb = reg_write_wb_;



    // ============================================
    //                Reordering Buffer
    // ============================================


    `ifdef tracer
        wire [31:0] commit_inst;
        wire [63:0] commit_rdata1, commit_rdata2;
        wire [4:0]  commit_rs1, commit_rs2;
        wire [63:0] commit_pc;
    `elsif HIWORDPROBE
        // HIWORDPROBE needs the retiring instr PC (rob_entries[head].pc) without
        // pulling in the full tracer RVFI logic. Declare a standalone wire and
        // connect rob_inst.commit_pc to it below (HIWORDPROBE-gated connection).
        wire [63:0] commit_pc;
    `endif

    logic rob_insert_id;// only valid AND fresh instructions are sent to the rob
    assign rob_insert_id = inst_valid_id & ~id_exe_reg_clr & id_exe_reg_en;
    rob #(
        .DEPTH(ROB_DEPTH)
    ) rob_inst (
        .clk            (clk            ),
        .reset_n        (reset_n        ),
        .valid_id       (rob_insert_id  ),
        .rd_id          (rd_id          ),
        .pc_id          (current_pc_id  ),
        .reg_write_id   (reg_write_id   ),
        .is_store_id    (mem_write_id   ),
        .is_atomic_id   (is_atomic_id   ),
        .next_rob_id    (next_rob_id    ),
`ifdef tracer
        .inst_id        (inst_id        ),
        .reg_rdata1_wb  (reg_rdata1_wb  ),
        .reg_rdata2_wb  (reg_rdata2_wb  ),
        .rs1_wb         (rs1_wb         ),
        .rs2_wb         (rs2_wb         ),
`endif
        .rob_stall      (rob_stall      ),
        .rob_empty      (rob_empty      ),
        .pc_sel_mem     (pc_sel_mem     ),
        .trap_mret_mem  (trap_mret_mem  ),
        .trap_sret_mem  (trap_sret_mem  ),
`ifdef DFAULT_DEFER_EPC
        .rob_id_mem     (dfault_fire ? rob_head : rob_id_mem),
`else
        .rob_id_mem     (rob_id_mem     ),
`endif
        .next_pc_mem    (pc_jump_mem    ),
        .exception_mem  (exception_mem  ),
        .exception_code_mem(exception_mem ? e_code_mem : 6'd0),
        .mtval_mem      (exception_mem ? mtval : 64'd0),
        
        .complete_wb    (inst_valid_wb & ~mem_to_reg_wb & ~mem_write_wb & ~is_atomic_wb),
        .rob_id_wb      (rob_id_wb      ),
        .rd_data_wb     (reg_wdata_wb   ),

        .lsu_complete   (lsu_rob_complete_mem),
`ifdef LSUACC
        .lsu_accept_o   (lsu_accept_w),
`endif
`ifdef ROB_GEN_TAG
        .lsu_rob_gen    (lsu_rob_gen),
        .gen_query_id   (rob_gen_query_id),
        .gen_query_val  (rob_gen_query_val),
`ifdef STQ_GEN_TAG
        .rob_head_gen_o (stq_rob_head_gen_w),
`endif
`endif
        .lsu_rob_id     (lsu_rob_id_mem ),
        .lsu_st_rob_id  (lsu_st_rob_id_mem),
        .lsu_rd_data    (lsu_rob_data_mem ),
`ifdef DFAULT_DEFER_EPC
        .lsu_rob_stall  (lsu_rob_stall | dfault_commit_block),
`else
        .lsu_rob_stall  (lsu_rob_stall),
`endif
`ifdef DPRECHECK_STGATE
        .lsu_st_comp_valid(lsu_st_comp_valid & ~(dprecheck_st_pending & (lsu_st_rob_id_mem == rob_id_mem))),
`else
        .lsu_st_comp_valid(lsu_st_comp_valid),
`endif

        // AMO: flip is_store on ROB entry
        .lsu_amo_set_store(lsu_amo_set_store),
        .lsu_amo_rob_id   (lsu_amo_rob_id),

        .mul_complete   (mul_ready      ),
        .mul_rob_id     (mul_rob_id     ),
        .mul_rd_data    (mul_result_mem ),

        .div_complete   (div_ready),
        .div_rob_id     (div_rob_id),
        .div_rd_data    (div_result),
        .trap_flush     (trap),
`ifdef SATP_WRITE_REFETCH
        .sfencevmaM     (sfencevmaM | satp_wr_mem),
`else
        .sfencevmaM     (sfencevmaM),
`endif
        .fenceiM        (fenceiM),

        .commit_reg     (commit_reg     ),
        .commit_rob_id  (commit_rob_id  ),
        .commit_rd      (commit_rd      ),
        .commit_data    (commit_data    ),
        .commit_store   (commit_store   ),
        .commit_is_atomic(), // unused at data_path level
`ifdef tracer
        .commit_inst    (commit_inst    ),
        .commit_rdata1  (commit_rdata1  ),
        .commit_rdata2  (commit_rdata2  ),
        .commit_rs1     (commit_rs1     ),
        .commit_rs2     (commit_rs2     ),
        .commit_pc      (commit_pc      ),

`elsif HIWORDPROBE
        .commit_pc      (commit_pc      ),
`endif
        .commit_pc_select(commit_pc_select), // TODO: not needed 
        .commit_trap_mret(commit_trap_mret),
        .commit_trap_sret(commit_trap_sret),
        .commit_next_pc (commit_next_pc ),   // TODO: needed for exceptions 
        .commit_exception(commit_exception),
        .commit_exception_code(commit_exception_code),
        .commit_exception_pc(commit_exception_pc),
        .commit_mtval   (commit_mtval),
`ifdef FWD_GEN_FIX
        .rs1_gen_i      (fwdgen_rs1_w),
        .rs2_gen_i      (fwdgen_rs2_w),
        .gen_query2_id  (rob_id_exe  ),
        .gen_query2_val (fwdgen_exe_w),
`endif
        .rs1_rob_id     (rs1_rob_id  ),
        .rs2_rob_id     (rs2_rob_id  ),
        .rob_rs1_ready  (rob_rs1_ready  ),
        .rob_rs2_ready  (rob_rs2_ready  ),
        .rob_rs1_data   (rob_rs1_data   ),
        .rob_rs2_data   (rob_rs2_data   ),
        .flush_reg_id   (flush_reg_id   ),
        .flush_rst      (flush_rst      ),
        .rob_head_o          (rob_head          ),
        .rob_n_o             (rob_n             ),
        .rob_head_is_store_o (rob_head_is_store ),
`ifdef INT_BOUNDARY_GATE
        .rob_head_commit_o   (rob_head_commit   ),
`endif
`ifdef ROBSTALL_CLASS
        .rob_stall_code_o   (rob_stall_code),
        .rob_stall_pc_o     (rob_stall_pc),
        .rob_stall_info_o   (rob_stall_info),
        .rob_disc_o         (rob_disc),
`endif
`ifdef DPRECHECK_STGATE
        .lsu_st_direct_valid (lsu_st_direct_valid & ~dprecheck_st_pending)
`else
        .lsu_st_direct_valid (lsu_st_direct_valid)
`endif
`ifdef PCWITNESS
        ,.pcwit_trig_pc_i    (pcwit_trig_w)
        ,.pcwit_v0_o         (pcwit_v0_w)
        ,.pcwit_v1_o         (pcwit_v1_w)
        ,.pcwit_v2_o         (pcwit_v2_w)
        ,.pcwit_cnt_o        (pcwit_cnt_w)
        ,.pcwit_bad_o        (pcwit_bad_w)
        ,.pcwit_badi_o       (pcwit_badi_w)
`endif
    );

    // exceptions signals can be added here TODO:
    // .rob_flush_rob_id_i(6'b0), // tied to 0 as it's unused
    // lsu_inst instantiation...

// data and pc changed to 64 bits
    `ifdef tracer
        assign rvfi_insn      = commit_inst;
        assign rvfi_rs1_addr  = commit_rs1;
        assign rvfi_rs2_addr  = commit_rs2;
        assign rvfi_rd_addr   = commit_rd;
        assign rvfi_rs1_rdata = commit_rdata1;
        assign rvfi_rs2_rdata = commit_rdata2;
        assign rvfi_rd_wdata  = commit_data;
        assign rvfi_pc_rdata  = commit_pc;
        assign rvfi_pc_wdata  = pc_sel_wb ? current_pc_if1 : current_pc_mem;
        assign rvfi_mem_addr  = 63'd0;
        assign rvfi_mem_rdata = 63'd0;
        assign rvfi_mem_wdata = 63'd0;
        assign rvfi_valid     = commit_reg & ~commit_trap_mret & ~commit_trap_sret;
    `endif

    // ============================================
    //         Outputs to Top Level (I-Cache Control)
    // ============================================
    assign SATP_REGW_o         = SATP_REGW;
    assign current_priv_mode_o = current_priv_mode;
    assign ITLBMissF_o         = ITLBMissF;
    assign hptw_stall_o        = hptw_stall;
`ifdef NOPROG_WDOG
    assign noprog_release_o    = noprog_release;
`endif

`ifdef HPTWPROBE
    // Drive the raw HPTWPROBE nets out to soc_top (capture happens there).
    assign dbg_hp_dtlbmiss   = DTLBMissM;
    assign dbg_hp_itlbmiss   = ITLBMissF;
    assign dbg_hp_dtlbwrite  = DTLBWriteM;
    assign dbg_hp_itlbwrite  = ITLBWriteF;
    assign dbg_hp_lsva       = mem_addr_mem_virt;
    assign dbg_hp_pte        = PTE;
    assign dbg_hp_pagetype   = PageType;
    assign dbg_hp_wstate     = hptw_walker_state;
    assign dbg_hp_selhptw    = sel_hptw;
    assign dbg_hp_dtlbwalk   = hptw_dtlb_walk;
    assign dbg_hp_hptwrw     = hptw_rw_probe;
    assign dbg_hp_rd_gated   = dcache_rd_gated;
    assign dbg_hp_wr_gated   = dcache_wr_gated;
    assign dbg_hp_cpu_accept = dcache_cpu_accept_o;
    assign dbg_hp_dcache_ack = dcache_ack_o;
    assign dbg_hp_rd_accepted= hptw_rd_accepted_q;
    assign dbg_hp_own_ack    = hptw_own_ack;
    assign dbg_hp_bus_stall  = hptw_bus_stall_input;
`endif

`ifdef UCPROBE
    // UCPROBE drives (2026-06-21): pure observation of the uncached-MMIO path.
    // (A) uncached AXI handshake
    assign dbg_uc_state        = uc_state_q;
    assign dbg_uc_arvalid      = uncached_axi_arvalid_o;
    assign dbg_uc_arready      = uncached_axi_arready_i;
    assign dbg_uc_rvalid       = uncached_axi_rvalid_i;
    assign dbg_uc_rready       = uncached_axi_rready_o;
    assign dbg_uc_rresp        = uncached_axi_rresp_i;
    assign dbg_uc_ack          = uc_ack_q;
    assign dbg_uc_stall        = uncached_stall;
    assign dbg_uc_araddr       = uncached_axi_araddr_o[7:2];
    assign dbg_uc_awvalid      = uncached_axi_awvalid_o;
    assign dbg_uc_bvalid       = uncached_axi_bvalid_i;
    // (B) stall unit + control + PC
    assign dbg_uc_atomic_stall = atomic_unit_stall;
    assign dbg_uc_lsu_stall    = lsu_stall;
    assign dbg_uc_selhptw      = sel_hptw;
    assign dbg_uc_dtlbmiss     = DTLBMissM;
    assign dbg_uc_memread      = core_mem_read;
    assign dbg_uc_memwrite     = mem_write_mem;
    assign dbg_uc_commit_reg   = commit_reg;
    assign dbg_uc_wbregen      = mem_wb_reg_en;
    assign dbg_uc_pcmem        = current_pc_mem[6:0];
    // (C) data + ack + addr
    assign dbg_uc_memaddr      = mem_addr_mem[15:0];
    assign dbg_uc_rdata        = uc_rdata_q[15:0];
    assign dbg_uc_dcache_ack   = dcache_ack_o;
`endif

`ifdef UCPDBG
    // UCPDBG drives (2026-06-21): the UC READ fire-gate INPUTS + AXI handshake packed into
    // one 16-bit bus. GATE INPUTS FIRST (the suspects for the PLIC-read freeze). Pure
    // combinational view of existing nets (no logic change). Bit map mirrors the
    // port-declaration comment above and ucp_mark_debug.xdc.
    // (UCP3 carried the PA region byte + dcache<->L2 handshake; superseded by UCP4 below.)
    // UCP5 REPACK (2026-06-21): STICKY-LATCHED DTLB multi-match state FIRST. The latch records
    // the BAD lookup's match-state regardless of when the freeze is sampled (the prior immediate
    // UCP4 caught the M-stage stall with Matches idle -> nmatch=0). Decisive bit = [0]:
    //   [0]    dbg_saw_multimatch   ★ DECISIVE: 1 => a DTLB multi-match (popcnt>=2) occurred
    //                               during boot = H1; 0 => never happened = H2.
    //   [4:1]  dbg_lat_nmatch       how many lines matched at the bad (first multi-match) lookup
    //   [6:5]  dbg_lat_hitpagetype  merged page-type at the multi-match (00=kilo,01=mega,
    //                               10=giga,11=tera; non-zero => a superpage was in the merge)
    //   [14:7] dbg_lat_pa_hi        mem_addr_mem[31:24] at the multi-match (expect 0x80 = DDR)
    //   [15]   is_dcacheable        live PMA cacheability sanity bit
    assign dbg_ucp = {
        is_dcacheable,                // [15]   live PMA cacheability (sanity)
        dbg_lat_pa_hi,                // [14:7] latched PA[31:24] at the multi-match (expect 0x80)
        dbg_lat_hitpagetype,          // [6:5]  latched HitPageType (>0 => superpage merged)
        dbg_lat_nmatch,               // [4:1]  latched match count at the bad lookup
        dbg_saw_multimatch            // [0]    sticky: 1 => H1 multi-match occurred, 0 => H2
    };
`endif

`ifdef COREPROBE
    // Drive the raw COREPROBE pipeline/trap nets out to soc_top (capture there).
    assign dbg_c_pc_if       = current_pc_if;
    assign dbg_c_iv_if2      = inst_valid_if2;
    assign dbg_c_iv_id       = inst_valid_id;
    assign dbg_c_iv_exe      = inst_valid_exe;
    assign dbg_c_iv_mem      = inst_valid_mem;
    assign dbg_c_iv_wb       = inst_valid_wb;
    assign dbg_c_rob_stall   = rob_stall;
    assign dbg_c_rob_stall_id= rob_stall_id;
    assign dbg_c_rob_empty   = rob_empty;
    assign dbg_c_lsu_stall   = lsu_stall;
    assign dbg_c_atomic_stall= atomic_unit_stall;
    assign dbg_c_flush_div   = flush_div;
    assign dbg_c_commit_reg  = commit_reg;
    assign dbg_c_commit_store= commit_store;
    assign dbg_c_cmt_exc     = commit_exception;
    assign dbg_c_cmt_exc_code= commit_exception_code;
    assign dbg_c_cmt_pc_sel  = commit_pc_select;
    assign dbg_c_cmt_mret    = commit_trap_mret;
    assign dbg_c_cmt_sret    = commit_trap_sret;
    assign dbg_c_exc_inflight= exception_inflight;
    assign dbg_c_rob_head    = rob_head;
    assign dbg_c_next_rob_id = next_rob_id;
    assign dbg_c_rob_n       = rob_n;
    assign dbg_c_cmt_exc_pc  = commit_exception_pc;
    assign dbg_c_cmt_next_pc = commit_next_pc;
`endif

`ifdef HIWORDPROBE
    // ========================================================================
    // HIWORDPROBE drives (2026-06-19): observe the deterministic high-word drop.
    // A "drop" = the high 32 bits are 0x00000000 while the low word's MSB is 1
    // (bit[31]==1) — i.e. a value that SHOULD have sign-extended to 0xffffffff
    // but came out zero-extended. We compute the drop bit IN HARDWARE for each
    // tap so the ILA triggers on ONE bit (saves trigger-comparator LUTs — the
    // production+fix-stack design is LUT-tight, see core_mark_debug rev3 note).
    // ========================================================================
    function automatic logic hiword_drop (input logic [63:0] v);
        // high word all-zero AND low word is negative-as-32bit (bit 31 set)
        hiword_drop = (v[63:32] == 32'h0000_0000) && (v[31] == 1'b1);
    endfunction

    // (1) WRITEBACK / RETIRE — the architectural result written to the regfile.
    assign dbg_w_wb_data  = commit_data;
    assign dbg_w_wb_rd    = commit_rd;
    assign dbg_w_wb_valid = commit_reg;
    assign dbg_w_wb_pc    = commit_pc;
    // qualify the drop by an actual reg-write retiring (avoid false fire on x0 / idle)
    assign dbg_w_wb_drop  = commit_reg && (commit_rd != 5'd0) && hiword_drop(commit_data);

    // (2) EXE / ALU result — catches a *w sign-ext producer dropping its high word.
    assign dbg_w_exe_res    = result_exe;
    assign dbg_w_exe_isword = is_word_exe;
    assign dbg_w_exe_fun3   = fun3_exe;
    assign dbg_w_exe_drop   = inst_valid_exe && hiword_drop(result_exe);

    // (3) LOAD-RETURN — both the raw cache read and the post-aligner ROB result.
    assign dbg_w_ld_cache = mem_rdata_mem_cache;
    assign dbg_w_ld_rob   = lsu_rob_data_mem;
    assign dbg_w_ld_fun3  = fun3_mem;
    // qualify by a load completing into the ROB this cycle
    assign dbg_w_ld_drop  = lsu_rob_complete_mem && hiword_drop(lsu_rob_data_mem);
`ifdef CT_MULTISRC
    // --- multi-stage flight recorder taps (complete-path capture) ---
    assign dbg_w_ld_valid    = lsu_rob_complete_mem;                 // C/E valid
`ifdef LDROBID_TAP
    // ⭐ 2026-08-04 THE LAST UNKNOWN. Measured: the load's completion is CORRECT (right value,
    // right rd, lsu_rob_complete_mem asserted) and the ROB STILL never retires it. The remaining
    // question is whether the completion is aimed at the WRONG ENTRY. Expose the completion's
    // rob_id, the ROB head, and the guard's own pass/fail so the ring answers it outright.
    // Guard (rob.sv:329) accepts only if (lsu_rob_dist < num_entries) && valid && !complete.
    assign dbg_w_ld_robid  = lsu_rob_id_mem;
    assign dbg_w_rob_head  = rob_head;
`endif
    assign dbg_w_ld_pc       = current_pc_mem;
    assign dbg_w_ld_addr     = mem_addr_mem;
    assign dbg_w_ld_rd       = rd_mem;
    assign dbg_w_bridge_data = cache_mem_out_read_data;              // B: 256b refill line
    assign dbg_w_bridge_addr = cache_mem_out_addr;
    assign dbg_w_bridge_valid= cache_read_done_ms;                   // real read_done_q pulse (rd&ack never overlap)
    assign dbg_w_fwd1_data   = reg_rdata1_id;                        // F: forwarding-mux output op1
    assign dbg_w_rf1_data    = rf_rdata1;         // stage1 raw regfile read
    assign dbg_w_x1_data     = rdata1_frw_exe;    // stage3 post-ID/EX-register operand
    assign dbg_w_alu1_data   = alu_op1_exe;       // stage4 ALU input
    assign dbg_w_alures      = alu_result_exe;    // stage5 ALU output
    assign dbg_w_exe_pc      = current_pc_exe;    // EXE join key
    assign dbg_w_exe_valid_t = inst_valid_exe;
    assign dbg_w_imm_exe     = imm_exe;
    assign dbg_w_inst_id     = inst_id;
    assign dbg_w_jtgt_mem    = pc_jump_mem;
    assign dbg_w_jpc_mem     = current_pc_mem;
    assign dbg_w_jtaken_mem  = pc_sel_mem;
    assign dbg_w_instpc_id   = current_pc_id;
    assign dbg_w_robid_id    = {{(5-$bits(rob_id_id)){1'b0}}, rob_id_id};
    assign dbg_w_robid_exe   = {{(5-$bits(rob_id_exe)){1'b0}}, rob_id_exe};
    assign dbg_w_fwd_pc      = current_pc_id;
    assign dbg_w_fwd_rs1     = rs1_id;
    assign dbg_w_fwd_valid   = (forward_rd1_id != 3'b000);           // op1 sourced from a forward (not regfile)
    // --- WRITE-PATH taps: core store -> cache writeback -> AXI write ---
    assign dbg_w_st_valid    = core_mem_write;                       // W1: store in MEM (addr valid now)
    assign dbg_w_st_addr     = mem_addr_mem;                         // W1: store PA
    // (W1 data = dbg_w_st_data = mem_wdata_frw_mem, already surfaced)
    assign dbg_w_wbk_data    = cache_mem_out_write_data;             // W2: 256b dirty-line writeback
    assign dbg_w_wbk_addr    = cache_mem_out_addr;
    assign dbg_w_wbk_valid   = cache_mem_out_wr;                     // W2: writeback request (data valid)
    assign dbg_w_axiw_data   = cache_axi_wdata;                      // W3: AXI W beat
    assign dbg_w_axiw_addr   = cache_axi_awaddr;
    assign dbg_w_axiw_valid  = cache_axi_wvalid & cache_axi_wready;  // W3: beat transfer
`endif
`ifdef CT_MISSSRC
    // fix12 MISS source: rising edges of the level miss signals (one pulse per event) plus the
    // 1-cycle TLB-write pulses. PC = MEM-stage PC for D-side kinds, IF1 PC otherwise; addr = the
    // missing address (D VA / L2 refill line / fetch VA). Bit 4 (I$ AXI AR) is OR-ed in at soc_top.
    logic miss_dtlb_q, miss_itlb_q, miss_l2rd_q, miss_selhptw_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin miss_dtlb_q<=1'b0; miss_itlb_q<=1'b0; miss_l2rd_q<=1'b0; miss_selhptw_q<=1'b0; end
        else begin miss_dtlb_q<=DTLBMissM; miss_itlb_q<=ITLBMissF; miss_l2rd_q<=cache_mem_out_rd; miss_selhptw_q<=sel_hptw; end
    end
    wire miss_k0 = DTLBMissM & ~miss_dtlb_q;
    wire miss_k1 = ITLBMissF & ~miss_itlb_q;
    wire miss_k2 = cache_mem_out_rd & ~miss_l2rd_q;
    wire miss_k4 = sel_hptw & ~miss_selhptw_q;
    wire miss_k5 = miss_k4 & DTLBMissM;   // walk start with a D-TLB miss pending = D-side walk (define-independent)
    wire miss_k6 = DTLBWriteM;
    wire miss_k7 = ITLBWriteF;
    wire miss_dside = miss_k0 | miss_k2 | miss_k5 | miss_k6;
    // fix14 (2026-09-08): how does each walk END on silicon? k3 = walk aborted by a pipeline flush,
    // k8 = I-walk fault, k9 = D-walk fault (both are the walker's delayed fault outputs).
    wire miss_k3 = mem_wb_reg_clr & sel_hptw;
    wire miss_k8 = hptw_instr_page_fault | hptw_instr_access_fault;
    wire miss_k9 = LSULoadPageFaultM | LSUStoreAmoPageFaultM;
    assign dbg_w_miss_kind  = {miss_k9, miss_k8, miss_k7, miss_k6, miss_k5, miss_k4, miss_k3, miss_k2, miss_k1, miss_k0};
    assign dbg_w_miss_valid = |dbg_w_miss_kind;
    assign dbg_w_miss_pc    = miss_dside ? current_pc_mem : current_pc_if1;
    assign dbg_w_miss_addr  = miss_k2 ? {32'b0, cache_mem_out_addr} : (miss_dside ? mem_addr_mem_virt : current_pc_if1);
`endif

    // (4) STORE data — the value being written to memory (fills the stack slot).
    assign dbg_w_st_data = mem_wdata_frw_mem;
    assign dbg_w_st_drop = inst_valid_mem && mem_write_mem && hiword_drop(mem_wdata_frw_mem);

    // (5) ANY-DROP OR (single trigger bit) + exact-value match (alternate trigger).
    assign dbg_w_any_drop = dbg_w_wb_drop | dbg_w_exe_drop | dbg_w_ld_drop | dbg_w_st_drop;
    // exact silicon corrupt value 0x00000000_8278ee73 on any of the 4 buses
    assign dbg_w_val_match =
          (commit_data        == 64'h0000_0000_8278_ee73)
        | (result_exe         == 64'h0000_0000_8278_ee73)
        | (lsu_rob_data_mem   == 64'h0000_0000_8278_ee73)
        | (mem_wdata_frw_mem  == 64'h0000_0000_8278_ee73);
    // low32 == 0x8278ee73 on any bus, EITHER high word (catch the value with the
    // correct 0xffffffff high word too, to confirm the producing instruction).
    assign dbg_w_lo_match =
          (commit_data[31:0]       == 32'h8278_ee73)
        | (result_exe[31:0]        == 32'h8278_ee73)
        | (lsu_rob_data_mem[31:0]  == 32'h8278_ee73)
        | (mem_wdata_frw_mem[31:0] == 32'h8278_ee73);
`endif

`ifdef MSTATUS_LEAK_DETECT
    // ========================================================================
    // MSTATUS_LEAK_DETECT (2026-07-28) — hunt the deterministic mstatus SXL/UXL
    // (0x0000000a) upper-word leak into register-restore loads / stores / results.
    // Board crash: epc=0x0000000a20000282, ra=0x0000000a00000880 — both carry
    // mstatus[35:32]={SXL=2,UXL=2}=0xa in the upper word (csr_file.sv:1145 OR-in).
    // Flags any 64-bit value on the store-data / load-return / commit / effective-
    // address buses whose upper word == 0x0000000a. Legit mstatus save/restore
    // (trap frames) also carries 0xa upper, BUT with a low word inside the mstatus
    // field range and is NEVER used as an address -> is_leak_val() (low word has
    // bits outside the mstatus field) + the ADDR hit are the smoking gun. Fires on
    // FIRST of each class and logs all occurrences. SIM-ONLY (ifdef-gated).
    // ========================================================================
    localparam [31:0] MSTATUS_HI        = 32'h0000_000a;
    localparam [31:0] MSTATUS_LOW_VALID = 32'h007F_FFFF; // mstatus [22:0] field range
    reg ml_first_store, ml_first_load, ml_first_cmt, ml_first_addr;
    initial begin ml_first_store=1'b0; ml_first_load=1'b0; ml_first_cmt=1'b0; ml_first_addr=1'b0; end

    function automatic logic is_leak_val (input logic [63:0] v);
        // upper == mstatus SXL/UXL constant AND low word has bits OUTSIDE the
        // mstatus field => a real address/data with a leaked hiword (not a saved mstatus).
        is_leak_val = (v[63:32] == MSTATUS_HI) && ((v[31:0] & ~MSTATUS_LOW_VALID) != 32'b0);
    endfunction

    always @(posedge clk) if (reset_n) begin
        // (A) STORE data carrying the leak — the root: 0xa enters memory here.
        if (inst_valid_mem && mem_write_mem && (mem_wdata_frw_mem[63:32]==MSTATUS_HI)) begin
            $display("[MLEAK-STORE]%s t=%0t PC=%h inst=%h stdata=%h addr=%h leak=%0d",
                ml_first_store?"":" FIRST", $time, current_pc_mem, inst_mem,
                mem_wdata_frw_mem, mem_addr_mem, is_leak_val(mem_wdata_frw_mem));
            ml_first_store <= 1'b1;
        end
        // (B) LOAD return carrying the leak — a register-restore load of the value.
        if (lsu_rob_complete_mem && (lsu_rob_data_mem[63:32]==MSTATUS_HI)) begin
            $display("[MLEAK-LOAD]%s t=%0t PC=%h inst=%h lddata=%h rob=%0d leak=%0d",
                ml_first_load?"":" FIRST", $time, current_pc_mem, inst_mem,
                lsu_rob_data_mem, rob_id_mem, is_leak_val(lsu_rob_data_mem));
            ml_first_load <= 1'b1;
        end
        // (C) COMMIT: a leaked value (address-like low word) written to a register.
        if (commit_reg && (commit_rd!=5'd0) && is_leak_val(commit_data)) begin
            $display("[MLEAK-COMMIT]%s t=%0t commitPC=%h rd=%0d data=%h rob=%0d",
                ml_first_cmt?"":" FIRST", $time, commit_pc, commit_rd, commit_data, commit_rob_id);
            ml_first_cmt <= 1'b1;
        end
        // (D) ADDRESS-USE — the fault manifestation: a load/store effective address
        //     whose upper word is the leak constant (a corrupted pointer dereferenced).
        if (inst_valid_mem && (mem_write_mem || mem_to_reg_mem) && (mem_addr_mem[63:32]==MSTATUS_HI)) begin
            $display("[MLEAK-ADDR]%s t=%0t PC=%h inst=%h addr=%h (corrupt ptr deref)",
                ml_first_addr?"":" FIRST", $time, current_pc_mem, inst_mem, mem_addr_mem);
            ml_first_addr <= 1'b1;
        end
        // (E) CLASSIC upper-DW-ZERO tear on a LOAD return — the board signature.
        //     A dropped sign-extended kernel pointer: upper word read back 0 while
        //     the low word is kernel-half shaped (bit31 set => 0x8xxxxxxx..0xffffffff,
        //     which for a canonical Sv39 kernel VA should have had upper == 0xffffffff).
        if (lsu_rob_complete_mem && (lsu_rob_data_mem[63:32]==32'h0) && lsu_rob_data_mem[31]) begin
            $display("[TEAR-LOAD-HIZERO] t=%0t PC=%h inst=%h lddata=%h rob=%0d",
                $time, current_pc_mem, inst_mem, lsu_rob_data_mem, rob_id_mem);
        end
        // (F) CLASSIC upper-DW-ZERO on a committed register value (dropped kernel ptr).
        if (commit_reg && (commit_rd!=5'd0) && (commit_data[63:32]==32'h0) && commit_data[31]) begin
            $display("[TEAR-COMMIT-HIZERO] t=%0t commitPC=%h rd=%0d data=%h rob=%0d",
                $time, commit_pc, commit_rd, commit_data, commit_rob_id);
        end
    end
`endif

`ifdef DIAG_HIWORD
    // ========================================================================
    // DIAG_HIWORD drives (2026-06-19): RIGOROUS source-side high-word-drop.
    //
    // Robustness (lessons from a prior ILA): every probe bundle is registered
    // ONE cycle into a flop BEFORE the ILA samples it (the ILA reads a static
    // flop, exactly like the dbg_w_* path), and each drop flag is computed from
    // the SAME registered bits. The PC fields are single contiguous packed
    // buses (mark_debug'd whole, not scattered) so the capture decodes cleanly.
    // ========================================================================

    // --- raw source-side condition signals (combinational, sampled this cycle) ---
    // SITE A: fun3_mem[2]==0 => signed load; fun3_mem[1:0] selects width.
    //   lb=000 lh=001 lw=010 ld=011 lbu=100 lhu=101 lwu=110
    // The aligner passes the selected low word through unextended, so for a
    // signed lw, lsu_rob_data_mem[31] IS selected_word[31]; lh -> [15]; lb -> [7].
    wire d_lda_valid    = lsu_rob_complete_mem;
    wire d_lda_signed   = (fun3_mem[2] == 1'b0);            // signed load
    wire d_lda_is_lw    = d_lda_signed && (fun3_mem[1:0] == 2'b10);
    wire d_lda_is_lh    = d_lda_signed && (fun3_mem[1:0] == 2'b01);
    wire d_lda_is_lb    = d_lda_signed && (fun3_mem[1:0] == 2'b00);
    wire d_lda_signbit  = d_lda_is_lw ? lsu_rob_data_mem[31]
                        : d_lda_is_lh ? lsu_rob_data_mem[15]
                        : d_lda_is_lb ? lsu_rob_data_mem[7]
                        :               1'b0;
    // RIGOROUS drop: the architecturally-mandated all-ones high region is NOT all-ones.
    //   lw  -> bits [63:32] must be 32'hFFFFFFFF
    //   lh  -> bits [63:16] must be 48'hFFFFFFFFFFFF
    //   lb  -> bits [63:8]  must be 56'hFF..FF
    wire d_lda_lw_bad   = d_lda_is_lw && lsu_rob_data_mem[31] && (lsu_rob_data_mem[63:32] != 32'hFFFFFFFF);
    wire d_lda_lh_bad   = d_lda_is_lh && lsu_rob_data_mem[15] && (lsu_rob_data_mem[63:16] != 48'hFFFFFFFFFFFF);
    wire d_lda_lb_bad   = d_lda_is_lb && lsu_rob_data_mem[7]  && (lsu_rob_data_mem[63:8]  != 56'hFFFFFFFFFFFFFF);
    wire d_lda_drop_c   = d_lda_valid && (d_lda_lw_bad | d_lda_lh_bad | d_lda_lb_bad);

    // SITE C: ALU *w op. is_word_exe marks a *w op; result_exe[31] is the low-word
    // sign bit; result_exe[63:32] must be all-ones when that bit is 1.
    wire d_aluw_valid   = inst_valid_exe && is_word_exe;
    wire d_aluw_signbit = result_exe[31];
    wire d_aluw_drop_c  = d_aluw_valid && result_exe[31] && (result_exe[63:32] != 32'hFFFFFFFF);

    // ------------------------------------------------------------------------
    // SITE D — immediate sign-extension (imm_gen, ID/decode stage). RIGOROUS.
    //
    // imm_gen.sv assembles imm = csr_inst ? {59'd0, inst[19:15]}
    //                                     : {{32{imm32[31]}}, imm32}
    // with imm32[31] = inst[31]. So for every NON-CSR I/S/B-format instruction the
    // architecture MANDATES imm_id[63:32] == {32{inst_id[31]}}. When inst_id[31]==1
    // that region MUST be 32'hFFFFFFFF. This {32{inst[31]}} replication is the ONE
    // sign-bit->32 fanout on the immediate path; a silicon high-fanout drop here
    // makes imm_id[63:32]=0 on a negative immediate (e.g. addi/ld/sd/branch with a
    // negative offset = all kernel pointer math) — exactly the -0xFDD offset born
    // high32=0 seen at the fault.
    //
    // EXCLUDE: U-type (lui/auipc — imm32[30:12] come from inst, NOT a sign-ext of
    // inst[31] to the high word) and CSR immediates (zero-extended, {59'd0,...}).
    // J-type (jal) is also excluded — its imm is sign-extended too but jal targets
    // are PC-relative control flow, not the data values we are hunting; including
    // it only adds noise. The covered set is the sign-extended I-type (loads,
    // addi/slti/sltiu/xori/ori/andi, jalr), S-type (stores), B-type (branches).
    //   i_signext = i_type & ~csr  (i_type per imm_gen = ~(jal|branch|store|u))
    // is computed from the SAME decode control bits imm_gen consumes, so the flag
    // is exactly aligned to imm_gen's sign-extend cone. In zero-delay sim
    // imm_id[63:32]=={32{inst_id[31]}} always, so d_imm_drop_c is ALWAYS 0 in sim.
    wire d_imm_u_type   = lui_id | auipc_id;
    wire d_imm_i_type   = ~(jal_id | branch_id | mem_write_id | d_imm_u_type);
    wire d_imm_i_sx     = d_imm_i_type & ~csr_inst_id;     // sign-extended I-type (not CSR)
    wire d_imm_signext  = d_imm_i_sx | mem_write_id | branch_id; // I/S/B sign-ext formats
    wire d_imm_valid    = inst_valid_id & d_imm_signext & ~csr_inst_id;
    wire d_imm_signbit  = inst_id[31];
    // RIGOROUS drop: a sign-extended I/S/B immediate with inst[31]==1 whose high
    // word is not all-ones.
    wire d_imm_drop_c   = d_imm_valid && inst_id[31] && (imm_id[63:32] != 32'hFFFFFFFF);

    // ------------------------------------------------------------------------
    // SITE E — RIGOROUS store-data path (sd only). MEM stage.
    //
    // mem_wdata_frw_mem = the FULL 64-bit store SOURCE (rs2 value, regfile read or
    // forwarded) entering the store path. mem_wdata_mem = IHWriteDataM, the
    // doubleword the LSU/HPTW hands to the cache/memory. For a 64-bit store
    // (funct3==3'b011 == sd) the store path is a straight pass-through, so
    // store_data_to_mem[63:32] MUST equal rs2_source[63:32]. A mismatch means the
    // store path itself dropped the high word (NOT merely a spill of an
    // already-dropped register). sb/sh/sw are EXCLUDED — their high bits are
    // architecturally don't-care, so a mismatch there is benign. In zero-delay sim
    // the two are bit-identical for sd, so d_st_rig_drop_c is ALWAYS 0 in sim.
    wire d_strig_valid  = inst_valid_mem && mem_write_mem && (fun3_mem == 3'b011);
    wire d_strig_drop_c = d_strig_valid && (mem_wdata_mem[63:32] != mem_wdata_frw_mem[63:32]);

    // ------------------------------------------------------------------------
    // SITE F — RIGOROUS lui sign-extension (U-type, ID/decode stage). NEW (DIAG #3).
    //
    // LUI's writeback value is the U-type immediate: the mem-stage result mux
    // selects in2=imm_mem when lui_mem (data_path.sv:3577-3582). imm_gen.sv
    // assembles imm = {{32{imm32[31]}}, imm32} with imm32[31]=inst[31]
    // (imm_gen.sv:52,88). For U-type imm32 = {inst[31], inst[30:12], 12'b0},
    // so lui rd = {{32{inst[31]}}, inst[31:12], 12'b0}: the high word [63:32] is a
    // PURE {32{inst[31]}} replication — the same un-protected 1->32 sign-bit fanout
    // as the load aligner, EXCLUDED from Site D (imm) which only covers I/S/B.
    // When inst_id[31]==1 the high word MUST be 32'hFFFFFFFF. A silicon high-fanout
    // drop here yields e.g. `lui 0xfffff` -> 0x00000000_fffff000 instead of
    // 0xffffffff_fffff000 = the EXACT -0xFDD corrupt-offset signature.
    // In zero-delay sim imm_id[63:32]=={32{inst_id[31]}} always -> ALWAYS 0 in sim.
    wire d_lui_valid    = inst_valid_id & lui_id;
    wire d_lui_signbit  = inst_id[31];
    wire d_lui_drop_c   = d_lui_valid && inst_id[31] && (imm_id[63:32] != 32'hFFFFFFFF);

    // ------------------------------------------------------------------------
    // SITE G — RIGOROUS auipc high word (U-type, EXE/adder stage). NEW (DIAG #3).
    //
    // auipc rd = pc + {{32{inst[31]}}, inst[31:12], 12'b0}. In EXE the ALU op1 mux
    // selects current_pc_exe when auipc_exe (data_path.sv:1498-1501) and op2 = imm_exe
    // (alu_src), so result_exe = current_pc_exe + imm_exe. To get a ZERO-false-positive
    // RIGOROUS flag (carry-correct regardless of imm sign), the expected high word is
    // RECOMPUTED locally — pc_hi + imm_hi + carry-out-of-the-low-32 add — and compared
    // against result_exe[63:32]. This single check catches BOTH a U-imm sign-ext drop
    // (imm_exe[63:32] != {32{inst[31]}}) AND an adder/high-word drop, and is always
    // bit-identical to result_exe[63:32] in zero-delay sim -> ALWAYS 0 in sim.
    // Gated on current_pc_exe[63:32]==0xFFFFFFFF (kernel-VA) per the DIAG #3 spec so
    // the trigger focuses on kernel execution; the recompute (not a bare !=all-ones)
    // is what makes it false-positive-free even when a large positive U-imm carries.
    wire        d_auipc_valid  = inst_valid_exe && auipc_exe;
    wire        d_auipc_lo_cy  = (({1'b0, current_pc_exe[31:0]} + {1'b0, imm_exe[31:0]}) >> 32) & 1'b1;
    wire [31:0] d_auipc_hi_exp = current_pc_exe[63:32] + imm_exe[63:32] + {31'd0, d_auipc_lo_cy};
    wire        d_auipc_drop_c = d_auipc_valid
                               && (current_pc_exe[63:32] == 32'hFFFFFFFF)
                               && (result_exe[63:32] != d_auipc_hi_exp);

    // --- register the probe bundles one cycle (static flop for the ILA) ---
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dbg_d_lda_fun3     <= 3'd0;
            dbg_d_lda_signbit  <= 1'b0;
            dbg_d_lda_hi       <= 4'd0;
            dbg_d_lda_drop     <= 1'b0;
            dbg_d_lda_pc       <= 40'd0;
            dbg_d_lda_pc_hi    <= 1'b0;
            dbg_d_aluw_signbit <= 1'b0;
            dbg_d_aluw_hi      <= 4'd0;
            dbg_d_aluw_drop    <= 1'b0;
            dbg_d_aluw_pc      <= 40'd0;
            dbg_d_imm_fmt      <= 3'd0;
            dbg_d_imm_signbit  <= 1'b0;
            dbg_d_imm_hi       <= 4'd0;
            dbg_d_imm_drop     <= 1'b0;
            dbg_d_imm_pc       <= 40'd0;
            dbg_d_strig_srchi  <= 4'd0;
            dbg_d_strig_dsthi  <= 4'd0;
            dbg_d_st_rig_drop  <= 1'b0;
            dbg_d_strig_pc     <= 40'd0;
            dbg_d_lui_signbit  <= 1'b0;
            dbg_d_lui_hi       <= 4'd0;
            dbg_d_lui_drop     <= 1'b0;
            dbg_d_lui_pc       <= 40'd0;
            dbg_d_auipc_hi     <= 4'd0;
            dbg_d_auipc_drop   <= 1'b0;
            dbg_d_auipc_pc     <= 40'd0;
        end else begin
            // SITE A
            dbg_d_lda_fun3     <= fun3_mem;
            dbg_d_lda_signbit  <= d_lda_signbit;
            dbg_d_lda_hi       <= {lsu_rob_data_mem[63], lsu_rob_data_mem[48],
                                   lsu_rob_data_mem[40], lsu_rob_data_mem[32]};
            dbg_d_lda_drop     <= d_lda_drop_c;
            dbg_d_lda_pc       <= current_pc_mem[39:0];
            dbg_d_lda_pc_hi    <= (current_pc_mem[63:32] == 32'hFFFFFFFF);
            // SITE C
            dbg_d_aluw_signbit <= d_aluw_signbit;
            dbg_d_aluw_hi      <= {result_exe[63], result_exe[48],
                                   result_exe[40], result_exe[32]};
            dbg_d_aluw_drop    <= d_aluw_drop_c;
            dbg_d_aluw_pc      <= current_pc_exe[39:0];
            // SITE D — immediate sign-extension (ID stage)
            dbg_d_imm_fmt      <= {branch_id, mem_write_id, d_imm_i_sx};
            dbg_d_imm_signbit  <= d_imm_signbit;
            dbg_d_imm_hi       <= {imm_id[63], imm_id[48], imm_id[40], imm_id[32]};
            dbg_d_imm_drop     <= d_imm_drop_c;
            dbg_d_imm_pc       <= current_pc_id[39:0];
            // SITE E — rigorous store (sd source vs to-mem)
            dbg_d_strig_srchi  <= {mem_wdata_frw_mem[63], mem_wdata_frw_mem[48],
                                   mem_wdata_frw_mem[40], mem_wdata_frw_mem[32]};
            dbg_d_strig_dsthi  <= {mem_wdata_mem[63], mem_wdata_mem[48],
                                   mem_wdata_mem[40], mem_wdata_mem[32]};
            dbg_d_st_rig_drop  <= d_strig_drop_c;
            dbg_d_strig_pc     <= current_pc_mem[39:0];
            // SITE F — rigorous lui sign-ext (ID stage)
            dbg_d_lui_signbit  <= d_lui_signbit;
            dbg_d_lui_hi       <= {imm_id[63], imm_id[48], imm_id[40], imm_id[32]};
            dbg_d_lui_drop     <= d_lui_drop_c;
            dbg_d_lui_pc       <= current_pc_id[39:0];
            // SITE G — rigorous auipc high word (EXE stage)
            dbg_d_auipc_hi     <= {result_exe[63], result_exe[48],
                                   result_exe[40], result_exe[32]};
            dbg_d_auipc_drop   <= d_auipc_drop_c;
            dbg_d_auipc_pc     <= current_pc_exe[39:0];
        end
    end

    // GLOBAL RIGOROUS-ONLY trigger from the REGISTERED drop bits (same flop stage).
    // Excludes the (dropped) heuristic store flag — every term here fires only on a
    // genuine ISA-violating sign-ext high-word drop, so the FIRST firing during boot
    // unambiguously identifies the site + PC with zero false positives.
    assign dbg_d_rig_any = dbg_d_lda_drop | dbg_d_aluw_drop | dbg_d_imm_drop | dbg_d_st_rig_drop;

    // PRIMARY TRIGGER (DIAG #3): RIGOROUS SOURCE-ONLY OR. The store flag
    // (dbg_d_st_rig_drop) is DELIBERATELY EXCLUDED — DIAG #2 proved on silicon that
    // it fires on PROPAGATION (a register SPILL where the source was already dropped
    // and the store-data fix re-heals it), so it preempts and MASKS the true source.
    // dbg_d_src_any ORs only the five SOURCE sites (load aligner, ALU *w, imm I/S/B,
    // lui, auipc) — the FIRST firing now unambiguously pins the originating site + PC.
    assign dbg_d_src_any = dbg_d_lda_drop | dbg_d_aluw_drop | dbg_d_imm_drop
                         | dbg_d_lui_drop | dbg_d_auipc_drop;
`endif

`ifdef DIAG_CONSUME
    //=================================================================
    // DIAG_CONSUME (2026-06-19): CYCLE-ALIGNED 4-stage consume-path high-word-drop
    // localiser. See DIAG_CONSUME_ILA_2026_06_19.md.
    //
    // The 64-bit load value flows through 4 stages (cycle T = the data-RAM read):
    //   STAGE 1  data_r            l2_cache_core_vipt.sv:1542  way+word mux out  cyc T
    //   STAGE 2  inport_data_rd_o  (= data_rd_q, LDRET_ACKLATCH +1)              cyc T+1
    //            in data_path this is dcache_rdata_raw (l2_cache .inport_data_rd_o)
    //   STAGE 3  lsu_rob_data_o    lsu.sv:530 (LDALIGN_LATCH OFF -> combinational
    //            from mem_rdata_mem_i = inport_data_rd_o)                        cyc T+1
    //            in data_path this is lsu_rob_data_mem
    //   STAGE 4  rob_entries[id].rd_data <= lsu_rd_data  rob.sv:291 (registered) cyc T+2
    //            faithfully modelled here: register stage3 on lsu_complete.
    //
    // To make all FOUR values for ONE load appear at the SAME ILA sample (the cycle the
    // ROB capture lands, T+2): delay stage1 by +2, stage2 by +1, stage3 by +1, stage4
    // by +0 (the ROB-model register IS the T+2 reference).
    //=================================================================
    // STAGE 1 source: data_r, brought up combinational from the L2 (cyc T).
    // STAGE 1 alignment: +2 (two pipeline flops) -> lands at T+2.
    logic [63:0] dc_s1_d1_q, dc_s1_d2_q;
    // STAGE 2 source: dcache_rdata_raw = inport_data_rd_o (cyc T+1). alignment: +1.
    logic [63:0] dc_s2_d1_q;
    // STAGE 3 source: lsu_rob_data_mem = lsu_rob_data_o (cyc T+1). alignment: +1.
    logic [63:0] dc_s3_d1_q;
    // STAGE 4: faithful rob.sv:291 model — capture lsu_rob_data_mem on lsu_complete.
    // This IS the T+2 reference edge; no extra delay.
    logic [63:0]               dc_s4_rob_q;
    logic [$clog2(ROB_DEPTH)-1:0] dc_s4_robid_q;
    // ROB-id / complete strobe aligned to the s3 sample (one flop, T+2).
    logic [$clog2(ROB_DEPTH)-1:0] dc_robid_d1_q;
    logic                         dc_complete_d1_q;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dc_s1_d1_q       <= 64'd0;
            dc_s1_d2_q       <= 64'd0;
            dc_s2_d1_q       <= 64'd0;
            dc_s3_d1_q       <= 64'd0;
            dc_s4_rob_q      <= 64'd0;
            dc_s4_robid_q    <= '0;
            dc_robid_d1_q    <= '0;
            dc_complete_d1_q <= 1'b0;
        end else begin
            // STAGE 1: data_r(T) -> +1 -> +2
            dc_s1_d1_q <= dbg_c_data_r_w;
            dc_s1_d2_q <= dc_s1_d1_q;
            // STAGE 2: inport_data_rd_o(T+1) -> +1
            dc_s2_d1_q <= dcache_rdata_raw;
            // STAGE 3: lsu_rob_data_o(T+1) -> +1
            dc_s3_d1_q <= lsu_rob_data_mem;
            // STAGE 4: faithful ROB capture model (rob.sv:289-291). Lands at T+2,
            // co-incident with the +1-aligned stage3.
            if (lsu_rob_complete_mem) begin
                dc_s4_rob_q   <= lsu_rob_data_mem;
                dc_s4_robid_q <= lsu_rob_id_mem;
            end
            // id/complete aligned to the s3 sample edge.
            dc_robid_d1_q    <= lsu_rob_id_mem;
            dc_complete_d1_q <= lsu_rob_complete_mem;
        end
    end

    // Aligned stage values (all valid for the SAME load at this ILA sample).
    assign dbg_c_s1_data_r = dc_s1_d2_q;   // T+2
    assign dbg_c_s2_inport = dc_s2_d1_q;   // T+2
    assign dbg_c_s3_lsu    = dc_s3_d1_q;   // T+2
    assign dbg_c_s4_rob    = dc_s4_rob_q;  // T+2 (ROB-capture model)

    // Per-boundary high-word TRANSITION-drop flags: fire only where bits[63:32] go
    // non-zero -> zero across an adjacent aligned boundary. 0 in zero-delay sim.
    assign dbg_c_drop_ldret = (dbg_c_s1_data_r[63:32] != 32'h0) && (dbg_c_s2_inport[63:32] == 32'h0);
    assign dbg_c_drop_lsu   = (dbg_c_s2_inport[63:32] != 32'h0) && (dbg_c_s3_lsu[63:32]    == 32'h0);
    assign dbg_c_drop_rob   = (dbg_c_s3_lsu[63:32]    != 32'h0) && (dbg_c_s4_rob[63:32]    == 32'h0);
    assign dbg_c_any_drop   = dbg_c_drop_ldret | dbg_c_drop_lsu | dbg_c_drop_rob;

    // Context: hi nibbles, the load's ROB id, completion, low-16 sanity.
    assign dbg_c_s1_hi = {dbg_c_s1_data_r[63], dbg_c_s1_data_r[48], dbg_c_s1_data_r[40], dbg_c_s1_data_r[32]};
    assign dbg_c_s2_hi = {dbg_c_s2_inport[63], dbg_c_s2_inport[48], dbg_c_s2_inport[40], dbg_c_s2_inport[32]};
    assign dbg_c_s3_hi = {dbg_c_s3_lsu[63],    dbg_c_s3_lsu[48],    dbg_c_s3_lsu[40],    dbg_c_s3_lsu[32]};
    assign dbg_c_s4_hi = {dbg_c_s4_rob[63],    dbg_c_s4_rob[48],    dbg_c_s4_rob[40],    dbg_c_s4_rob[32]};
    assign dbg_c_lsu_rob_id   = {{(5-$clog2(ROB_DEPTH)){1'b0}}, dc_s4_robid_q};
    assign dbg_c_lsu_complete = dc_complete_d1_q;
    assign dbg_c_s4_lo        = dbg_c_s4_rob[15:0];
`endif

`ifdef TRACE_RTL
    //-----------------------------------------------------------------
    // TRACE_RTL (instrumentation, gated): pipeline-freeze + retire trace.
    // Tag = PIPE. Prints mem_wb_reg_en edges with its data_path-owned freeze
    // terms (lsu_stall, atomic_unit_stall — icache_stall is traced in
    // rv64imac_top where it lives), and every retire (commit_reg / commit_store)
    // so a freeze (mem_wb_reg_en stuck low with retire stopped) is visible.
    // Macro-off folds away -> byte-identical.
    //-----------------------------------------------------------------
    logic trc_mwre_q;
    always_ff @(posedge clk or negedge reset_n)
    if (!reset_n)
        trc_mwre_q <= 1'b0;
    else
    begin
        trc_mwre_q <= mem_wb_reg_en;
        if (mem_wb_reg_en != trc_mwre_q)
            $display("[%0t] PIPE mem_wb_reg_en %0d->%0d  lsu_stall=%0d atomic_unit_stall=%0d",
                     $time, trc_mwre_q, mem_wb_reg_en, lsu_stall, atomic_unit_stall);
        if (commit_reg)
            $display("[%0t] PIPE RETIRE commit_reg=1 rd=%0d rob_id=%0d data=%016h",
                     $time, commit_rd, commit_rob_id, commit_data);
        if (commit_store)
            $display("[%0t] PIPE RETIRE commit_store=1 rob_id=%0d",
                     $time, commit_rob_id);
    end
`endif


`ifdef REPLAY_PROBE
    // Additive, ifdef-gated, default-OFF. Detects the replay window: the same PC
    // retiring repeatedly while the program fails to advance.
    logic [63:0] rp_last_pc_q;
    integer      rp_same_cnt, rp_reported, rp_tot;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rp_last_pc_q <= 64'hFFFF_FFFF_FFFF_FFFF; rp_same_cnt <= 0; rp_reported <= 0; rp_tot <= 0;
        end else if (rob_head_commit) begin
            rp_tot <= rp_tot + 1;
            if (commit_exception_pc == rp_last_pc_q) begin
                rp_same_cnt <= rp_same_cnt + 1;
                if (rp_same_cnt >= 2 && rp_reported < 30) begin
                    rp_reported <= rp_reported + 1;
                    $display("[REPLAY] t=%0t commit#%0d SAME pc=%h x%0d | commit_reg=%b commit_store=%b trap=%b pc_sel_mem=%b rob_head=%0d lsu_stall=%b",
                             $time, rp_tot, commit_exception_pc, rp_same_cnt+1,
                             commit_reg, commit_store, trap, pc_sel_mem, rob_head, lsu_stall);
                end
            end else begin
                rp_same_cnt  <= 0;
                rp_last_pc_q <= commit_exception_pc;
            end
        end
    end
    // ring buffer of the last 16 committed PCs -> shows exactly where it loops
    logic [63:0] rp_ring [0:15];
    integer      rp_wr;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) rp_wr <= 0;
        else if (rob_head_commit) begin
            rp_ring[rp_wr[3:0]] <= commit_exception_pc;
            rp_wr <= rp_wr + 1;
        end
    end
    final begin
        integer k;
        $display("[REPLAY] total commits=%0d  max_same_pc_run=%0d", rp_tot, rp_same_cnt+1);
        $display("[REPLAY] last 16 committed PCs (oldest first):");
        for (k = 0; k < 16; k = k + 1)
            $display("   [%0d] %h", k, rp_ring[(rp_wr + k) % 16]);
    end
`endif


`ifdef MMU_STUCK_PROBE
    // Additive, ifdef-gated, default-OFF. Report the MMU/walker handshake when the
    // core stops retiring, to name which term is holding the pipeline.
    integer mp_idle, mp_rep;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin mp_idle <= 0; mp_rep <= 0; end
        else if (rob_head_commit) mp_idle <= 0;
        else begin
            mp_idle <= mp_idle + 1;
            if ((mp_idle == 400 || mp_idle == 5000 || mp_idle == 60000) && mp_rep < 12) begin
                mp_rep <= mp_rep + 1;
                $display("[MMUSTUCK] t=%0t idle=%0d | FWDPROG: commit_reg=%b commit_store=%b trap=%b mret=%b sret=%b | rob_head_commit=%b",
                         $time, mp_idle, commit_reg, commit_store, trap,
                         commit_trap_mret, commit_trap_sret, rob_head_commit);
            end
        end
    end
`endif


`ifdef PCEN_PROBE
    // Additive, ifdef-gated, default-OFF. Counts which pc_reg_en term is held
    // when the PC stops advancing.
    integer q_cyc, q_pcen, q_rob, q_ldh, q_ldhid, q_mul, q_div, q_divc, q_lsu, q_atom, q_rep;
    integer q_t1,q_t2,q_t3,q_t4,q_t5,q_t6;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            q_cyc<=0; q_pcen<=0; q_rob<=0; q_ldh<=0; q_ldhid<=0; q_mul<=0;
            q_div<=0; q_divc<=0; q_lsu<=0; q_atom<=0; q_rep<=0;
            q_t1<=0;q_t2<=0;q_t3<=0;q_t4<=0;q_t5<=0;q_t6<=0;
        end else begin
            q_cyc <= q_cyc + 1;
            if (pc_reg_en)        q_pcen  <= q_pcen + 1;
            if (rob_stall_id)     q_rob   <= q_rob + 1;
            if (rob_stall)        q_t1    <= q_t1 + 1;
            if (csr_inst_id & ~rob_empty) q_t2 <= q_t2 + 1;
            if (rob_read_stall)   q_t3    <= q_t3 + 1;
            if (stfwd_auipc_hazard) q_t4  <= q_t4 + 1;
            if (stfwd_wsd_hazard) q_t5    <= q_t5 + 1;
            if (stfwd_ld_base_hazard) q_t6 <= q_t6 + 1;
            if (load_hazard)      q_ldh   <= q_ldh + 1;
            if (lsu_stall)        q_lsu   <= q_lsu + 1;
            if (atomic_unit_stall)q_atom  <= q_atom + 1;
            if ((q_cyc % 250000) == 249999 && q_rep < 6) begin
                q_rep <= q_rep + 1;
                $display("[PCEN] cyc=%0d pc_reg_en=%0d | HELD BY: rob_stall_id=%0d || rob_full=%0d csr=%0d rob_read=%0d auipc=%0d wsd=%0d LD_BASE=%0d",
                         q_cyc, q_pcen, q_rob, q_t1, q_t2, q_t3, q_t4, q_t5, q_t6);
            end
        end
    end
    final $display("[PCEN-FINAL] cyc=%0d pc_reg_en=%0d rob=%0d load_hazard=%0d lsu=%0d atomic=%0d",
                   q_cyc, q_pcen, q_rob, q_ldh, q_lsu, q_atom);
`endif

endmodule