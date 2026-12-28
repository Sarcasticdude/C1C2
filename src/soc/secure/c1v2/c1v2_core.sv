// c1v2_core: Concordia-1 v2 core.
//
//   IF1/IF2  c1v2_fetch: word fetch, 3-word queue, aligner, RV32C expansion
//   ID       decode, regfile read (+WB forward), bypass-select precompute,
//            branch target, hazard check
//   EX       2:1/3:1 operand bypass (select from ID), simple ALU, branch
//            compare, AGU; TCM loads are issued from here
//   MEM      trap/interrupt decision, loads (data from TCM) / stores, CSR,
//            X unit (crypto), MUL/PQC (2 cycles), DIV (34), AMO, peripheral
//            port (registered request/ack), mret/fence.i/CSR-write flushes
//   WB       regfile write, retire trace
//
// Timing rules (docs/c1v2_plan.md): the global freeze only comes from
// registered state; traps act on valid bits only; forwarding into EX is a
// mux whose select was decided in ID; redirects to fetch are registered.
module c1v2_core
  import c1v2_pkg::*;
#(
    parameter logic [31:0] BOOT_ADDR  = 32'h0000_0000,
    parameter bit          HAS_ZKR    = 1'b1,
    parameter int          PMP_N      = 16,
    // SCC countermeasures (docs/c1v2_plan.md section 2)
    parameter bit          HAS_SHADOW = 1'b1,    // shadowed security CSRs
    parameter bit          HAS_PCCHK  = 1'b1,    // hardened PC
    parameter bit          HAS_RFECC  = 1'b1,    // register-file SECDED check
    parameter bit          HAS_DUMMY  = 1'b1,    // dummy-instruction insertion
    parameter logic [31:0] NMI_VEC    = 32'h0000_0100,
    // memory map (base / mask pairs)
    parameter logic [31:0] ROM_BASE   = 32'h0000_0000, ROM_MASK  = 32'hFFFF_E000,
    parameter logic [31:0] ITCM_BASE  = 32'h8000_0000, ITCM_MASK = 32'hFFFF_0000,
    parameter logic [31:0] DTCM_BASE  = 32'h8001_0000, DTCM_MASK = 32'hFFFF_8000,
    parameter logic [31:0] PERI_BASE  = 32'h2000_0000, PERI_MASK = 32'hFE00_0000,
    // two more windows on the peripheral port (C1C2: the application zone's
    // memory and devices). The defaults match no address.
    parameter logic [31:0] PERI2_BASE = 32'hFFFF_FFFF, PERI2_MASK = 32'h0000_0000,
    parameter logic [31:0] PERI3_BASE = 32'hFFFF_FFFF, PERI3_MASK = 32'h0000_0000
)(
    input  logic        clk,
    input  logic        rst_n,

    // instruction port (ROM / ITCM port A): request now, data next cycle
    output logic        if_req_o,
    output logic [31:0] if_addr_o,
    input  logic [31:0] if_rdata_i,
    input  logic        if_err_i,

    // data TCM port: loads requested from EX (data next cycle),
    // stores / AMO writes from MEM
    output logic        d_req_o,
    output logic        d_we_o,
    output logic [31:0] d_addr_o,
    output logic [3:0]  d_be_o,
    output logic [31:0] d_wdata_o,
    output logic [1:0]  d_wsel_o,       // write target {ITCM, DTCM}, from the MEM address
    input  logic [31:0] d_rdata_i,

    // peripheral port (Wishbone classic: req held until ack/err)
    output logic        p_req_o,
    output logic        p_we_o,
    output logic [31:0] p_addr_o,
    output logic [3:0]  p_be_o,
    output logic [31:0] p_wdata_o,
    input  logic [31:0] p_rdata_i,
    input  logic        p_ack_i,
    input  logic        p_err_i,

    input  logic        irq_ext_i,
    input  logic        irq_timer_i,
    input  logic        irq_soft_i,
    input  logic        nmi_i,            // NMI request (rising edge)

    // SCC alerts (sticky until reset)
    output logic        alert_fatal_o,
    output logic        alert_recov_o,

    // retire trace (one entry per retired instruction)
    output logic        tr_valid_o,
    output logic [1:0]  tr_priv_o,
    output logic [31:0] tr_pc_o,
    output logic [31:0] tr_insn_o,
    output logic        tr_compressed_o,
    output logic [4:0]  tr_rd_o,
    output logic        tr_rd_we_o,
    output logic [31:0] tr_rd_wdata_o,
    output logic        tr_mem_re_o,
    output logic        tr_mem_we_o,
    output logic [31:0] tr_mem_addr_o,
    output logic [31:0] tr_mem_wdata_o,
    output logic [1:0]  tr_mem_size_o,
    output logic        tr_trap_o,        // a trap was taken (on a non-retired instr)
    output logic [31:0] tr_trap_cause_o,

    output logic [31:0] dbg_pc_o,         // PC of the instruction in MEM

    // debug module (C1 debug_top core interface)
    input  logic        dbg_haltreq_i,
    input  logic        dbg_resumereq_i,
    output logic        core_halted_o,
    output logic        core_running_o,
    output logic        core_resumeack_o,
    input  logic        dbg_ar_en_i,      // abstract register access (1-cycle pulse)
    input  logic        dbg_ar_wr_i,
    input  logic [15:0] dbg_ar_ad_i,      // 0x0000-0x0FFF CSR, 0x1000-0x101F GPR
    input  logic [31:0] dbg_ar_do_i,
    output logic [31:0] dbg_ar_di_o,
    output logic        dbg_ar_done_o,
    input  logic        dbg_am_en_i,      // abstract memory access (held until done)
    input  logic        dbg_am_wr_i,
    input  logic [2:0]  dbg_am_st_i,      // size: 0 byte, 1 half, 2 word
    input  logic [31:0] dbg_am_ad_i,
    input  logic [31:0] dbg_am_do_i,
    output logic [31:0] dbg_am_di_o,
    output logic        dbg_am_done_o
);

  localparam logic [1:0] SEL_NONE = 2'd0, SEL_EXMEM = 2'd1, SEL_MEMWB = 2'd2;

  // =====================================================================
  // Global control (defined further down)
  // =====================================================================
  logic freeze;        // MEM busy: nothing moves (registered-state only)
  logic ex_hold;       // EX load waits for the data port (store in MEM)
  logic id_stall;      // ID waits for a late result of the instruction in EX
  logic mem_redir;     // trap / mret / fence.i / CSR flush from MEM
  logic ex_redir;      // taken branch / jump from EX (when EX advances)
  logic [31:0] mem_redir_pc, ex_redir_pc;

  logic        redir_q;
  logic [31:0] redir_pc_q;

  logic [1:0]  priv, dpriv;     // current / data-access (MPRV) privilege, from the CSRs
  logic        tw;

  // debug mode: RUN -> (halt request / ebreak / step) -> HALT -> (resume) -> RESUME -> RUN
  typedef enum logic [1:0] { D_RUN, D_HALT, D_RESUME } dstate_e;
  dstate_e     dstate_q;
  logic        dmode;             // halted (HALT or RESUME)
  assign dmode            = (dstate_q != D_RUN);
  assign core_halted_o    = dmode;
  assign core_running_o   = !dmode;
  assign core_resumeack_o = (dstate_q == D_RESUME);

  // =====================================================================
  // IF1 / IF2
  // =====================================================================
  logic        f_valid, f_ready, f_compressed, f_illc, f_fault;
  logic [31:0] f_pc, f_instr, f_raw, f_fault_addr;

  // ---- fetch PMP: checked on the request address in IF1, registered with
  // the word it returns
  logic [7:0]  pmpcfg  [PMP_N];
  logic [31:0] pmpaddr [PMP_N];
  logic [2:0]  mseccfg;            // {RLB, MMWP, MML}
  logic        if_pmp_ok, if_pmp_bad_q;
  c1v2_pmp #(.N(PMP_N)) u_ipmp (.addr_i(if_addr_o), .priv_i(priv), .rd_i(1'b0), .wr_i(1'b0),
                                .ex_i(1'b1), .cfg_i(pmpcfg), .addr_q_i(pmpaddr),
                                .mml_i(mseccfg[0]), .mmwp_i(mseccfg[1]), .ok_o(if_pmp_ok));

  c1v2_fetch u_fetch (
      .clk, .rst_n,
      .redir_i(redir_q), .redir_pc_i(redir_pc_q),
      .mem_req_o(if_req_o), .mem_addr_o(if_addr_o), .mem_rdata_i(if_rdata_i),
      .mem_err_i(if_err_i || if_pmp_bad_q),
      .valid_o(f_valid), .ready_i(f_ready), .pc_o(f_pc), .instr_o(f_instr), .raw_o(f_raw),
      .compressed_o(f_compressed), .illegal_c_o(f_illc), .fault_o(f_fault),
      .fault_addr_o(f_fault_addr));

  // ---- IF/ID register
  logic        ifid_v, ifid_c, ifid_illc, ifid_fault;
  logic [31:0] ifid_pc, ifid_instr, ifid_raw, ifid_fault_addr;

  // =====================================================================
  // ID
  // =====================================================================
  ctrl_t       id_c;
  logic [31:0] id_imm;
  logic        id_use1, id_use2;   // shallow (opcode-only) register use

  c1v2_decode u_dec (.instr_i(ifid_instr), .illegal_c_i(ifid_illc), .fault_i(ifid_fault),
                     .priv_i(priv), .tw_i(tw), .c_o(id_c), .imm_o(id_imm),
                     .use_rs1_o(id_use1), .use_rs2_o(id_use2));

  // regfile: 32 x 32 LUTRAM, 2 async read ports, written in WB. With
  // HAS_RFECC each word carries 7 SECDED check bits (SCC-CM-02); a mismatch
  // on a regfile read raises the fatal alert. The check runs beside the
  // operand path and is registered. All words start at 0 (check bits of 0
  // are 0), so never-written registers read clean.
  logic [31:0] rf [32];
  logic [6:0]  rf_ecc [32];
  logic        wb_we;
  logic [4:0]  wb_rd;
  logic [31:0] wb_wdata;
  initial for (int i = 0; i < 32; i++) begin rf[i] = '0; rf_ecc[i] = '0; end
  // debug GPR write (registered request; the pipeline is empty in debug mode)
  logic        dbg_gpr_we_q;
  logic [4:0]  dbg_gpr_rd_q;
  logic [31:0] dbg_gpr_wd_q;
  logic        rf_we;
  logic [4:0]  rf_wa;
  logic [31:0] rf_wd;
  assign rf_we = wb_we || (dbg_gpr_we_q && dbg_gpr_rd_q != 5'd0);
  assign rf_wa = wb_we ? wb_rd    : dbg_gpr_rd_q;
  assign rf_wd = wb_we ? wb_wdata : dbg_gpr_wd_q;
  always @(posedge clk) if (rf_we) begin
    rf[rf_wa]     <= rf_wd;
    rf_ecc[rf_wa] <= secded(rf_wd);
  end
  logic [31:0] rf_dbg;   // debug read port
  assign rf_dbg = (dbg_ar_ad_i[4:0] == 5'd0) ? 32'h0 : rf[dbg_ar_ad_i[4:0]];

  // Extended Hamming (39,32): data bits at the non-power-of-two positions
  // 3..38; check bit k (k < 6) = parity of positions with bit k set; check
  // bit 6 = overall parity.
  function automatic logic [6:0] secded(input logic [31:0] d);
    logic [6:0] c;
    int pos, j;
    c = '0; j = 0;
    for (pos = 1; pos <= 38; pos++) begin
      if ((pos & (pos - 1)) != 0) begin
        for (int k = 0; k < 6; k++) if (pos[k]) c[k] ^= d[j];
        j++;
      end
    end
    c[6] = ^{d, c[5:0]};
    return c;
  endfunction

  logic [31:0] id_a, id_b;
  always_comb begin
    id_a = (id_c.rs1 == 5'd0) ? 32'h0 :
           (wb_we && wb_rd == id_c.rs1) ? wb_wdata : rf[id_c.rs1];
    id_b = (id_c.rs2 == 5'd0) ? 32'h0 :
           (wb_we && wb_rd == id_c.rs2) ? wb_wdata : rf[id_c.rs2];
  end

  // regfile check (registered); x0 and forwarded values are not checked
  logic rf_err_q;
  logic rf_bad_a, rf_bad_b;
  assign rf_bad_a = (id_c.rs1 != 5'd0) && !(wb_we && wb_rd == id_c.rs1) &&
                    (secded(rf[id_c.rs1]) != rf_ecc[id_c.rs1]);
  assign rf_bad_b = (id_c.rs2 != 5'd0) && !(wb_we && wb_rd == id_c.rs2) &&
                    (secded(rf[id_c.rs2]) != rf_ecc[id_c.rs2]);

  // ID/EX register
  logic        idex_v;
  ctrl_t       idex_c;
  logic [31:0] idex_pc, idex_pcn, idex_raw, idex_imm, idex_tgt, idex_a, idex_b, idex_tval;
  logic        idex_comp, idex_dbg;     // idex_dbg: debugger-injected operation
  logic [1:0]  idex_sel_a, idex_sel_b;

  // EX/MEM register
  logic        exmem_v;
  ctrl_t       exmem_c;
  logic [31:0] exmem_pc, exmem_pcn, exmem_raw, exmem_res, exmem_a, exmem_b, exmem_addr,
               exmem_tval;
  logic        exmem_comp, exmem_misal, exmem_tcm, exmem_peri, exmem_rom, exmem_pmpf;
  logic        exmem_itcm, exmem_dtcm, exmem_dbg;

  // MEM/WB register
  logic        memwb_v;
  logic [4:0]  memwb_rd;
  logic        memwb_rd_we;
  logic [31:0] memwb_res;

  // bypass selects for the instruction moving ID -> EX
  function automatic logic [1:0] bsel(input logic [4:0] rs, input logic use_rs,
                                      input logic ev, input ctrl_t ec,
                                      input logic mv, input ctrl_t mc);
    if (!use_rs || rs == 5'd0) return SEL_NONE;
    if (ev && ec.rd_we && ec.rd == rs) return SEL_EXMEM;
    if (mv && mc.rd_we && mc.rd == rs) return SEL_MEMWB;
    return SEL_NONE;
  endfunction

  logic [1:0] id_sel_a, id_sel_b;
  assign id_sel_a = bsel(id_c.rs1, id_use1, idex_v, idex_c, exmem_v, exmem_c);
  assign id_sel_b = bsel(id_c.rs2, id_use2, idex_v, idex_c, exmem_v, exmem_c);

  // load-use and late-result hazard: the producer in EX finishes in MEM
  logic idex_late;
  assign idex_late = idex_v && idex_c.rd_we && idex_c.rd != 5'd0 &&
                     !(idex_c.res == RES_ALU || idex_c.res == RES_LINK);
  logic dummy_now;   // dummy-instruction slot (defined below)
  assign id_stall  = ifid_v && ((idex_late &&
                     ((id_use1 && id_c.rs1 == idex_c.rd) ||
                      (id_use2 && id_c.rs2 == idex_c.rd))) || dummy_now);

  logic [31:0] id_pcn, id_tgt;
  assign id_pcn = ifid_pc + (ifid_c ? 32'd2 : 32'd4);
  assign id_tgt = ifid_pc + id_imm;

  // mtval for exceptions found up to ID
  logic [31:0] id_tval;
  always_comb begin
    if (ifid_fault)                                 id_tval = ifid_fault_addr;
    else if (id_c.exc && id_c.exc_cause == EXC_ILLEGAL) id_tval = ifid_raw;
    else if (id_c.exc && id_c.exc_cause == EXC_BREAK)   id_tval = ifid_pc;
    else                                            id_tval = 32'h0;
  end

  // =====================================================================
  // EX
  // =====================================================================
  logic [31:0] ex_a, ex_b;
  always_comb begin
    unique case (idex_sel_a)
      SEL_EXMEM: ex_a = exmem_res;
      SEL_MEMWB: ex_a = memwb_res;
      default:   ex_a = idex_a;
    endcase
    unique case (idex_sel_b)
      SEL_EXMEM: ex_b = exmem_res;
      SEL_MEMWB: ex_b = memwb_res;
      default:   ex_b = idex_b;
    endcase
  end

  // ALU operands: pc (auipc) and the immediate were folded into the operand
  // registers in ID, so ex_a/ex_b feed the ALU directly.
  logic [31:0] agu, ex_res;
  c1v2_alu u_alu (.fn_i(idex_c.alu_fn), .link_i(idex_c.res == RES_LINK), .a_i(ex_a),
                  .b_i(ex_b), .l_i(idex_pcn), .y_o(ex_res));
  assign agu = ex_a + idex_imm;

  logic br_cond;
  always_comb begin
    unique case (idex_c.br_fn)
      BR_EQ:   br_cond = (ex_a == ex_b);
      BR_NE:   br_cond = (ex_a != ex_b);
      BR_LT:   br_cond = ($signed(ex_a) <  $signed(ex_b));
      BR_GE:   br_cond = ($signed(ex_a) >= $signed(ex_b));
      BR_LTU:  br_cond = (ex_a <  ex_b);
      default: br_cond = (ex_a >= ex_b);
    endcase
  end

  logic [31:0] cpuctrl;
  logic        dit;
  assign dit = cpuctrl[0];

  // In DIT mode every branch redirects (to the target or to pc+len), so a
  // branch costs the same taken or not.
  logic ex_taken, ex_jump;
  assign ex_taken = idex_c.branch && br_cond;
  assign ex_jump  = idex_c.jal || idex_c.jalr || ex_taken || (idex_c.branch && dit);
  assign ex_redir_pc = idex_c.jalr ? {agu[31:1], 1'b0} :
                       (idex_c.branch && !br_cond) ? idex_pcn : idex_tgt;

  // address decode / alignment for loads, stores, AMOs
  logic ex_misal, ex_rom, ex_itcm, ex_dtcm, ex_peri;
  assign ex_misal = (idex_c.size == 2'b01 && agu[0]) || (idex_c.size == 2'b10 && agu[1:0] != 2'b00);
  assign ex_rom   = (agu & ROM_MASK)  == ROM_BASE;
  assign ex_itcm  = (agu & ITCM_MASK) == ITCM_BASE;
  assign ex_dtcm  = (agu & DTCM_MASK) == DTCM_BASE;
  assign ex_peri  = (agu & PERI_MASK)  == PERI_BASE  ||
                    (agu & PERI2_MASK) == PERI2_BASE ||
                    (agu & PERI3_MASK) == PERI3_BASE;

  // data PMP: checked in EX on the AGU result (privilege can only change by a
  // trap / mret / CSR write, which flush EX), registered into EX/MEM
  logic ex_pmp_ok, ex_is_lr, ex_is_sc;
  assign ex_is_lr = idex_c.amo && idex_c.amo_fn == AMO_LR;
  assign ex_is_sc = idex_c.amo && idex_c.amo_fn == AMO_SC;
  c1v2_pmp #(.N(PMP_N)) u_dpmp (.addr_i(agu), .priv_i(dpriv),
                                .rd_i(idex_c.load || (idex_c.amo && !ex_is_sc)),
                                .wr_i(idex_c.store || (idex_c.amo && !ex_is_lr)), .ex_i(1'b0),
                                .cfg_i(pmpcfg), .addr_q_i(pmpaddr),
                                .mml_i(mseccfg[0]), .mmwp_i(mseccfg[1]), .ok_o(ex_pmp_ok));

  logic ex_go;   // EX moves into MEM this cycle
  logic ex_adv;  // same, without the MEM redirect (for data-register enables)
  assign ex_adv = idex_v && !freeze && !ex_hold;
  assign ex_go  = ex_adv && !mem_redir;
  assign ex_redir = ex_go && ex_jump;

  // =====================================================================
  // MEM
  // =====================================================================
  logic [5:0] mem_cyc_q;   // cycles this instruction has spent in MEM
  logic       mem_c0;
  assign mem_c0 = (mem_cyc_q == 6'd0);

  // ---- multi-cycle units (operands from EX/MEM)
  logic        is_mul, is_div, is_pqc, is_x, is_amo_rmw, is_lr, is_sc;
  assign is_mul     = exmem_c.res == RES_MUL;
  assign is_div     = exmem_c.res == RES_DIV;
  assign is_x       = exmem_c.res == RES_X;
  assign is_pqc     = is_x && exmem_c.x_fn == X_PQC;
  // decoded in EX, registered (keeps the funct5 compare out of the MEM
  // result select)
  logic exmem_lr, exmem_sc;
  assign is_lr      = exmem_lr;
  assign is_sc      = exmem_sc;
  assign is_amo_rmw = exmem_c.amo && !is_lr && !is_sc;

  logic [31:0] mul_y, div_y, pqc_y, x_y;
  logic        div_done;
  logic        mem_trap;   // defined below

  c1v2_mul u_mul (.clk, .cap_i(exmem_v && is_mul && mem_c0), .fn_i(exmem_c.mul_fn),
                  .a_i(exmem_a), .b_i(exmem_b), .y_o(mul_y));
  c1v2_div u_div (.clk, .rst_n, .start_i(exmem_v && is_div && mem_c0 && !mem_trap),
                  .fn_i(exmem_c.div_fn), .a_i(exmem_a), .b_i(exmem_b), .done_o(div_done),
                  .y_o(div_y));
  c1v2_pqc u_pqc (.clk, .rst_n, .cap_i(exmem_v && is_pqc && mem_c0),
                  .step_i(exmem_v && is_pqc && mem_cyc_q == 6'd1),
                  .step2_i(exmem_v && is_pqc && mem_cyc_q == 6'd2), .fn_i(exmem_c.pqc_fn),
                  .a_i(exmem_a), .b_i(exmem_b), .y_o(pqc_y));
  c1v2_xunit u_x (.fn_i(exmem_c.x_fn), .bs_i(exmem_c.x_bs), .a_i(exmem_a), .b_i(exmem_b),
                  .y_o(x_y));

  // ---- memory access classification (registered in EX)
  logic mem_acc, mem_ld, mem_st;
  assign mem_acc = exmem_c.load || exmem_c.store || exmem_c.amo;
  assign mem_ld  = exmem_c.load || is_lr;
  assign mem_st  = exmem_c.store;

  // access fault: no region, store/AMO to ROM, AMO/LR/SC outside the TCMs
  logic mem_afault;
  assign mem_afault = mem_acc && (
                        exmem_pmpf ||
                        (!exmem_tcm && !exmem_peri) ||
                        ((mem_st || exmem_c.amo) && exmem_rom) ||
                        (exmem_c.amo && !exmem_tcm));

  // ---- peripheral access (registered request, registered ack)
  logic        p_req_q, p_ack_q, p_err_q;
  logic [31:0] p_rdata_q;
  logic        mem_peri;
  assign mem_peri = mem_acc && exmem_peri && !exmem_misal && !mem_afault;

  // ---- CSR
  logic [31:0] csr_rdata, trap_target, mret_target;
  logic        csr_illegal, csr_flush, irq_pending;
  logic [4:0]  irq_cause;
  logic        csr_acc;
  assign csr_acc = exmem_v && exmem_c.csr && mem_c0;

  // ---- exception / interrupt decision (MEM cycle 0, plus late bus error)
  logic        exc_now;
  logic [4:0]  exc_cause;
  logic [31:0] exc_tval;
  logic        irq_now;
  always_comb begin
    exc_now = 1'b0; exc_cause = '0; exc_tval = '0;
    if (exmem_v && mem_c0) begin
      if (exmem_c.exc) begin
        exc_now = 1'b1; exc_cause = exmem_c.exc_cause; exc_tval = exmem_tval;
      end else if (mem_acc && exmem_misal) begin
        exc_now = 1'b1; exc_tval = exmem_addr;
        exc_cause = mem_ld ? EXC_LADDR_MISALIGN : EXC_SADDR_MISALIGN;
      end else if (mem_afault) begin
        exc_now = 1'b1; exc_tval = exmem_addr;
        exc_cause = mem_ld ? EXC_LACCESS : EXC_SACCESS;
      end else if (csr_illegal) begin
        exc_now = 1'b1; exc_cause = EXC_ILLEGAL; exc_tval = exmem_raw;
      end
    end else if (exmem_v && mem_peri && p_ack_q && p_err_q) begin
      exc_now = 1'b1; exc_tval = exmem_addr;
      exc_cause = mem_ld ? EXC_LACCESS : EXC_SACCESS;
    end
  end
  // Asynchronous events are taken before the instruction at the boundary
  // executes (as in Spike): NMI, then interrupts, then its exceptions.
  // Debug entry is taken like an interrupt, before everything else: on a
  // halt request, a pending single-step halt, or an ebreak with
  // dcsr.ebreakm/ebreaku. Debugger-injected operations never trap.
  logic nmi_pending, nmi_now, dbg_now, step_halt_q;
  logic dcsr_step, dcsr_stepie, dcsr_ebreakm, dcsr_ebreaku;
  logic [2:0] dbg_cause;
  logic ebreak_dbg;
  assign ebreak_dbg = exmem_c.ebreak && (priv == PRIV_M ? dcsr_ebreakm : dcsr_ebreaku);
  assign dbg_now  = exmem_v && mem_c0 && !exmem_dbg && !dmode &&
                    (dbg_haltreq_i || step_halt_q || ebreak_dbg);
  assign dbg_cause = ebreak_dbg ? 3'd1 : dbg_haltreq_i ? 3'd3 : 3'd4;
  assign nmi_now  = exmem_v && mem_c0 && !exmem_dbg && !dbg_now && nmi_pending &&
                    !(dcsr_step && !dcsr_stepie);
  assign irq_now  = exmem_v && mem_c0 && !exmem_dbg && !dbg_now && irq_pending && !nmi_now &&
                    !(dcsr_step && !dcsr_stepie);
  assign mem_trap = ((exc_now && !exmem_dbg) || irq_now || nmi_now) && !dbg_now;

  // ---- busy (registered state only; a trap overrides it)
  always_comb begin
    freeze = 1'b0;
    if (exmem_v) begin
      if (is_mul)                         freeze = mem_c0;
      else if (is_pqc)                    freeze = (mem_cyc_q < 6'd3);
      else if (is_div)                    freeze = mem_c0 || !div_done;
      else if (is_amo_rmw && exmem_tcm)   freeze = mem_c0;
      else if (mem_peri)                  freeze = !p_ack_q;
    end
  end

  // ---- loads: data from the TCM (cycle 0) or the peripheral register
  logic [31:0] ld_word, ld_val;
  assign ld_word = exmem_peri ? p_rdata_q : d_rdata_i;
  always_comb begin
    logic [31:0] sh;
    sh = ld_word >> {exmem_addr[1:0], 3'b000};
    unique case (exmem_c.size)
      2'b00:   ld_val = exmem_c.lunsigned ? {24'h0, sh[7:0]}  : {{24{sh[7]}},  sh[7:0]};
      2'b01:   ld_val = exmem_c.lunsigned ? {16'h0, sh[15:0]} : {{16{sh[15]}}, sh[15:0]};
      default: ld_val = ld_word;
    endcase
  end

  // ---- LR/SC reservation, AMO read-modify-write
  logic        resv_v_q;
  logic [29:0] resv_a_q;
  logic        sc_ok;
  assign sc_ok = resv_v_q && (resv_a_q == exmem_addr[31:2]);

  logic [31:0] amo_old_q, amo_new_q, amo_new;
  always_comb begin
    logic [31:0] o, b;
    o = d_rdata_i; b = exmem_b;
    unique case (exmem_c.amo_fn)
      AMO_ADD:  amo_new = o + b;
      AMO_XOR:  amo_new = o ^ b;
      AMO_OR:   amo_new = o | b;
      AMO_AND:  amo_new = o & b;
      AMO_MIN:  amo_new = ($signed(o) < $signed(b)) ? o : b;
      AMO_MAX:  amo_new = ($signed(o) > $signed(b)) ? o : b;
      AMO_MINU: amo_new = (o < b) ? o : b;
      AMO_MAXU: amo_new = (o > b) ? o : b;
      default:  amo_new = b;  // swap
    endcase
  end

  // ---- store data / byte enables
  logic [31:0] st_data;
  logic [3:0]  st_be;
  always_comb begin
    unique case (exmem_c.size)
      2'b00:   begin st_data = {4{exmem_b[7:0]}};  st_be = 4'b0001 << exmem_addr[1:0]; end
      2'b01:   begin st_data = {2{exmem_b[15:0]}}; st_be = exmem_addr[1] ? 4'b1100 : 4'b0011; end
      default: begin st_data = exmem_b;            st_be = 4'b1111; end
    endcase
  end

  // ---- data TCM port
  // Write slot (registered superset; the write itself is also gated by
  // the trap): a TCM store / SC in cycle 0, an AMO in cycle 1.
  logic wr_slot, d_we;
  assign wr_slot = exmem_v && exmem_tcm &&
                   (((mem_st || is_sc) && mem_c0) || (is_amo_rmw && !mem_c0));
  assign d_we    = wr_slot && !mem_trap && !exmem_misal && !mem_afault &&
                   (!is_sc || sc_ok);
  assign ex_hold = wr_slot && idex_v && (idex_c.load || idex_c.amo);

  // Load read: issued when EX moves on, not gated by the MEM trap decision
  // (a spurious TCM read has no side effect and keeps the trap logic off the
  // BRAM enable).
  assign d_req_o   = d_we || (idex_v && !freeze && !ex_hold && (idex_c.load || idex_c.amo));
  assign d_we_o    = d_we;
  assign d_addr_o  = wr_slot ? exmem_addr : agu;
  assign d_be_o    = is_amo_rmw || is_sc ? 4'b1111 : st_be;
  assign d_wdata_o = is_amo_rmw ? amo_new_q : st_data;
  assign d_wsel_o  = {exmem_itcm, exmem_dtcm};

  // ---- peripheral port
  assign p_req_o   = p_req_q;
  assign p_we_o    = mem_st;
  assign p_addr_o  = exmem_addr;
  assign p_be_o    = mem_st ? st_be : 4'b1111;
  assign p_wdata_o = st_data;

  // ---- MEM result
  logic [31:0] mem_res;
  always_comb begin
    unique case (exmem_c.res)
      RES_LOAD: mem_res = ld_val;
      RES_CSR:  mem_res = csr_rdata;
      RES_X:    mem_res = is_pqc ? pqc_y : x_y;
      RES_MUL:  mem_res = mul_y;
      RES_DIV:  mem_res = div_y;
      RES_AMO:  mem_res = is_sc ? {31'h0, !sc_ok} : is_lr ? ld_val : amo_old_q;
      default:  mem_res = exmem_res;
    endcase
  end

  logic mem_retire;   // MEM instruction completes this cycle (not a debug op)
  logic mem_done;     // MEM slot completes (incl. debug ops)
  assign mem_done   = exmem_v && !freeze && !mem_trap && !dbg_now;
  assign mem_retire = mem_done && !exmem_dbg;

  // ---- MEM redirects (younger instructions refetched)
  logic mem_mret, mem_mnret, mem_fencei;
  logic [31:0] mnret_target;
  assign mem_mret   = mem_retire && exmem_c.mret;
  assign mem_mnret  = mem_retire && exmem_c.mnret;
  assign mem_fencei = mem_retire && exmem_c.fence_i;
  // resume from debug mode redirects to dpc (registered request below)
  logic dbg_resume, dbg_resume_q;
  logic [31:0] dpc;
  assign mem_redir  = mem_trap || dbg_now || mem_mret || mem_mnret || mem_fencei ||
                      (mem_retire && csr_flush) || dbg_resume_q;
  assign mem_redir_pc = dbg_resume_q ? dpc : nmi_now ? NMI_VEC : mem_trap ? trap_target :
                        mem_mret ? mret_target : mem_mnret ? mnret_target : exmem_pcn;

  // =====================================================================
  // SCC countermeasures in the pipeline
  // =====================================================================
  // ---- hardened PC (SCC-CM-04): an independent expected-PC register,
  // reloaded on every redirect and advanced by the length of each
  // instruction fetch hands over; any other fetch PC is a fault.
  logic [31:0] exp_pc_q;
  logic        pc_err_q;
  logic        f_take;
  assign f_take = f_valid && f_ready;

  // ---- dummy instructions (SCC-CM-05): an LFSR seeded by firmware (CSR
  // 0x7C2, from the TRNG); when cpuctrl[1] is set, an ID cycle is replaced
  // by a bubble carrying random operands with probability 2^-(rate+1)
  logic        dseed_we;
  logic [31:0] dseed, lfsr_q;
  logic [7:0]  dmask;
  assign dmask     = 8'((9'd2 << cpuctrl[4:2]) - 9'd1);
  assign dummy_now = HAS_DUMMY && cpuctrl[1] && ifid_v && ((lfsr_q[7:0] & dmask) == 8'h0);

  c1v2_csr #(.HAS_ZKR(HAS_ZKR), .HAS_SHADOW(HAS_SHADOW), .PMP_N(PMP_N)) u_csr (
      .clk, .rst_n,
      .acc_i(csr_acc), .addr_i(exmem_c.csr_addr), .op_i(exmem_c.csr_op), .wr_i(exmem_c.csr_wr),
      .rd_i(exmem_c.csr_rd), .wdata_i(exmem_a),
      .commit_i(!mem_trap && !dbg_now && !(exmem_dbg && csr_illegal)),
      .rdata_o(csr_rdata), .illegal_o(csr_illegal), .flush_o(csr_flush),
      .trap_i(mem_trap && !nmi_now), .trap_irq_i(irq_now),
      .trap_cause_i(irq_now ? irq_cause : exc_cause),
      .trap_pc_i(exmem_pc), .trap_tval_i(irq_now ? 32'h0 : exc_tval),
      .mret_i(mem_mret), .nmi_take_i(nmi_now), .mnret_i(mem_mnret),
      .trap_target_o(trap_target), .mret_target_o(mret_target), .mnret_target_o(mnret_target),
      .retire_i(mem_retire),
      .irq_ext_i, .irq_timer_i, .irq_soft_i, .irq_pending_o(irq_pending), .irq_cause_o(irq_cause),
      .nmi_i, .nmi_pending_o(nmi_pending),
      .priv_o(priv), .dpriv_o(dpriv), .tw_o(tw), .cpuctrl_o(cpuctrl),
      .pmpcfg_o(pmpcfg), .pmpaddr_o(pmpaddr), .mseccfg_o(mseccfg),
      .dseed_we_o(dseed_we), .dseed_o(dseed),
      .dmode_i(dmode), .dbg_enter_i(dbg_now), .dbg_cause_i(dbg_cause),
      .dbg_resume_i(dbg_resume), .dpc_o(dpc), .dcsr_step_o(dcsr_step),
      .dcsr_stepie_o(dcsr_stepie), .dcsr_ebreakm_o(dcsr_ebreakm), .dcsr_ebreaku_o(dcsr_ebreaku),
      .pc_err_i(pc_err_q), .rf_err_i(rf_err_q),
      .alert_fatal_o, .alert_recov_o);


  // =====================================================================
  // Pipeline registers
  // =====================================================================
  logic id_go;   // ID moves into EX this cycle
  logic id_adv;  // same, without the redirects (for data-register enables)
  assign id_adv  = ifid_v && !freeze && !ex_hold && !id_stall;
  assign id_go   = id_adv && !mem_redir && !ex_redir;
  // fetch holds in debug mode (its queue keeps the words at dpc after resume)
  assign f_ready = !dmode && (!ifid_v || (!freeze && !ex_hold && !id_stall));

  // =====================================================================
  // Debug mode
  // =====================================================================
  // Abstract register (CSR) and memory accesses are executed as injected
  // operations: one ctrl_t bundle put into ID/EX while the pipeline is
  // empty, run through EX/MEM like any instruction (TCM / peripheral / CSR
  // paths, PMP), flagged so it never traps, retires or reaches the trace.
  logic is_gpr_ad;
  assign is_gpr_ad = (dbg_ar_ad_i >= 16'h1000) && (dbg_ar_ad_i <= 16'h101F);

  logic        ar_pend_q, ar_pwr_q, am_busy_q, dbg_infl_q, dbg_infl_am_q;
  logic [11:0] ar_pad_q;
  logic [31:0] ar_pdo_q;
  logic        inj;            // inject a debug operation into ID/EX this cycle
  logic        inj_am;         // ... and it is a memory access
  ctrl_t       inj_c;
  logic [31:0] inj_a, inj_b;
  assign inj_am = dmode && dbg_am_en_i && !am_busy_q && !dbg_infl_q && !ar_pend_q;
  assign inj    = (dstate_q == D_HALT) && !dbg_infl_q && !freeze && !idex_v && !exmem_v &&
                  (ar_pend_q || inj_am);
  always_comb begin
    inj_c = '0;
    inj_c.res = RES_ALU;
    inj_a = '0;
    inj_b = '0;
    if (!inj_am) begin           // CSR access (csrrw / csrrs x0-style)
      inj_c.csr = 1'b1; inj_c.res = RES_CSR; inj_c.csr_addr = ar_pad_q;
      inj_c.csr_op = ar_pwr_q ? CSR_RW : CSR_RS;
      inj_c.csr_wr = ar_pwr_q; inj_c.csr_rd = 1'b1;
      inj_a = ar_pwr_q ? ar_pdo_q : 32'h0;
    end else begin               // memory access
      inj_c.size = dbg_am_st_i[1:0]; inj_c.lunsigned = 1'b1;
      if (dbg_am_wr_i) inj_c.store = 1'b1;
      else begin inj_c.load = 1'b1; inj_c.res = RES_LOAD; end
      inj_a = dbg_am_ad_i;
      inj_b = dbg_am_do_i;
    end
  end

  logic step_arm_q;
  assign dbg_resume = (dstate_q == D_HALT) && dbg_resumereq_i && !dbg_infl_q && !ar_pend_q &&
                      !am_busy_q && !idex_v && !exmem_v;

  // EX operand values when EX holds but MEM moves on
  logic ex_capture;
  assign ex_capture = idex_v && ex_hold && !freeze;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      redir_q <= 1'b1; redir_pc_q <= BOOT_ADDR;
      ifid_v <= 1'b0; idex_v <= 1'b0; exmem_v <= 1'b0; memwb_v <= 1'b0;
      mem_cyc_q <= '0;
      p_req_q <= 1'b0; p_ack_q <= 1'b0; p_err_q <= 1'b0; p_rdata_q <= '0;
      resv_v_q <= 1'b0; resv_a_q <= '0; amo_old_q <= '0; amo_new_q <= '0;
      ifid_pc <= '0; ifid_instr <= '0; ifid_raw <= '0; ifid_c <= 1'b0; ifid_illc <= 1'b0;
      ifid_fault <= 1'b0; ifid_fault_addr <= '0;
      idex_c <= '0; idex_pc <= '0; idex_pcn <= '0; idex_raw <= '0; idex_imm <= '0;
      idex_tgt <= '0; idex_a <= '0; idex_b <= '0; idex_tval <= '0; idex_comp <= 1'b0;
      idex_sel_a <= SEL_NONE; idex_sel_b <= SEL_NONE;
      exmem_c <= '0; exmem_pc <= '0; exmem_pcn <= '0; exmem_raw <= '0; exmem_res <= '0;
      exmem_a <= '0; exmem_b <= '0; exmem_addr <= '0; exmem_tval <= '0; exmem_comp <= 1'b0;
      exmem_misal <= 1'b0; exmem_tcm <= 1'b0; exmem_peri <= 1'b0; exmem_rom <= 1'b0;
      exmem_pmpf <= 1'b0; if_pmp_bad_q <= 1'b0; exmem_itcm <= 1'b0; exmem_dtcm <= 1'b0;
      exp_pc_q <= BOOT_ADDR; pc_err_q <= 1'b0; rf_err_q <= 1'b0; lfsr_q <= 32'h1;
      exmem_lr <= 1'b0; exmem_sc <= 1'b0;
      idex_dbg <= 1'b0; exmem_dbg <= 1'b0;
      dstate_q <= D_RUN; dbg_resume_q <= 1'b0; step_arm_q <= 1'b0; step_halt_q <= 1'b0;
      ar_pend_q <= 1'b0; ar_pwr_q <= 1'b0; ar_pad_q <= '0; ar_pdo_q <= '0;
      am_busy_q <= 1'b0; dbg_infl_q <= 1'b0; dbg_infl_am_q <= 1'b0;
      dbg_gpr_we_q <= 1'b0; dbg_gpr_rd_q <= '0; dbg_gpr_wd_q <= '0;
      dbg_ar_di_o <= '0; dbg_ar_done_o <= 1'b0; dbg_am_di_o <= '0; dbg_am_done_o <= 1'b0;
      memwb_rd <= '0; memwb_rd_we <= 1'b0; memwb_res <= '0;
    end else begin
      if (if_req_o) if_pmp_bad_q <= !if_pmp_ok;

      // ---------------- debug mode
      dbg_resume_q  <= dbg_resume;
      dbg_ar_done_o <= 1'b0;
      dbg_am_done_o <= 1'b0;
      dbg_gpr_we_q  <= 1'b0;
      unique case (dstate_q)
        D_RUN:    if (dbg_now)    dstate_q <= D_HALT;
        D_HALT:   if (dbg_resume) dstate_q <= D_RESUME;
        default:  if (!dbg_resumereq_i) dstate_q <= D_RUN;
      endcase
      // single step: after one instruction completes (or traps), halt before the next
      if (dbg_resume)                                 step_arm_q <= dcsr_step;
      else if (dbg_now)                               step_arm_q <= 1'b0;
      if (dbg_now)                                    step_halt_q <= 1'b0;
      else if (step_arm_q && (mem_retire || mem_trap)) step_halt_q <= 1'b1;
      // abstract register access: GPRs directly, CSRs as an injected operation
      if (dbg_ar_en_i) begin
        if (is_gpr_ad || !dmode) begin
          dbg_ar_di_o   <= is_gpr_ad ? rf_dbg : 32'h0;
          dbg_ar_done_o <= 1'b1;
          if (is_gpr_ad && dbg_ar_wr_i && dmode) begin
            dbg_gpr_we_q <= 1'b1; dbg_gpr_rd_q <= dbg_ar_ad_i[4:0]; dbg_gpr_wd_q <= dbg_ar_do_i;
          end
        end else begin
          ar_pend_q <= 1'b1; ar_pwr_q <= dbg_ar_wr_i; ar_pad_q <= dbg_ar_ad_i[11:0];
          ar_pdo_q <= dbg_ar_do_i;
        end
      end
      if (inj) begin
        dbg_infl_q <= 1'b1; dbg_infl_am_q <= inj_am;
        if (!inj_am) ar_pend_q <= 1'b0;
        else         am_busy_q <= 1'b1;
      end
      if (exmem_v && exmem_dbg && (mem_done || (exc_now && mem_c0))) begin
        dbg_infl_q <= 1'b0;
        if (dbg_infl_am_q) begin dbg_am_di_o <= mem_res; dbg_am_done_o <= 1'b1; end
        else               begin dbg_ar_di_o <= mem_res; dbg_ar_done_o <= 1'b1; end
      end
      if (am_busy_q && !dbg_am_en_i) am_busy_q <= 1'b0;

      // hardened PC
      if (redir_q)      exp_pc_q <= redir_pc_q;
      else if (f_take)  exp_pc_q <= exp_pc_q + (f_compressed ? 32'd2 : 32'd4);
      pc_err_q <= HAS_PCCHK && f_take && !redir_q && (f_pc != exp_pc_q);

      // register-file check
      rf_err_q <= HAS_RFECC && ifid_v && ((id_use1 && rf_bad_a) || (id_use2 && rf_bad_b));

      // dummy-instruction LFSR (x^32 + x^22 + x^2 + x + 1, Galois)
      if (dseed_we) lfsr_q <= dseed | 32'h1;
      else          lfsr_q <= {1'b0, lfsr_q[31:1]} ^ (lfsr_q[0] ? 32'h8020_0003 : 32'h0);

      // ---------------- redirect to fetch (registered)
      redir_q    <= mem_redir || ex_redir;
      redir_pc_q <= mem_redir ? mem_redir_pc : ex_redir_pc;

      // ---------------- IF/ID
      // valid bits take the flushes; data registers do not (timing: keeps
      // the branch / trap decision off their clock enables)
      if (mem_redir || ex_redir || dmode) ifid_v <= 1'b0;
      else if (f_ready)                   ifid_v <= f_valid;
      if (f_ready) begin
        ifid_pc         <= f_pc;
        ifid_instr      <= f_instr;
        ifid_raw        <= f_raw;
        ifid_c          <= f_compressed;
        ifid_illc       <= f_illc;
        ifid_fault      <= f_fault;
        ifid_fault_addr <= f_fault_addr;
      end

      // ---------------- ID/EX
      if (inj)                       idex_v <= 1'b1;
      else if (mem_redir || ex_redir) idex_v <= 1'b0;
      else if (!freeze && !ex_hold)  idex_v <= id_go;
      if (inj) begin
        idex_c <= inj_c; idex_a <= inj_a; idex_b <= inj_b; idex_imm <= '0;
        idex_sel_a <= SEL_NONE; idex_sel_b <= SEL_NONE; idex_dbg <= 1'b1;
        idex_pc <= '0; idex_pcn <= '0; idex_raw <= '0; idex_comp <= 1'b0; idex_tval <= '0;
      end else
      if (ex_capture) begin
        idex_a <= ex_a; idex_b <= ex_b; idex_sel_a <= SEL_NONE; idex_sel_b <= SEL_NONE;
      end else if (!freeze && !ex_hold && dummy_now) begin
        // dummy slot: the bubble going into EX carries random operands
        idex_a <= lfsr_q; idex_b <= {lfsr_q[15:0], lfsr_q[31:16]} ^ ifid_pc;
        idex_sel_a <= SEL_NONE; idex_sel_b <= SEL_NONE;
      end else if (!freeze && !ex_hold) begin
        if (id_adv) begin
          idex_dbg   <= 1'b0;
          idex_c     <= id_c;
          idex_pc    <= ifid_pc;
          idex_pcn   <= id_pcn;
          idex_raw   <= ifid_raw;
          idex_comp  <= ifid_c;
          idex_imm   <= id_imm;
          idex_tgt   <= id_tgt;
          idex_a     <= id_c.op1_pc  ? ifid_pc : id_a;
          idex_b     <= id_c.op2_imm ? id_imm  : id_b;
          idex_tval  <= id_tval;
          idex_sel_a <= id_c.op1_pc  ? SEL_NONE : id_sel_a;
          idex_sel_b <= id_c.op2_imm ? SEL_NONE : id_sel_b;
        end
      end

      // ---------------- EX/MEM
      if (mem_redir)    exmem_v <= 1'b0;
      else if (!freeze) exmem_v <= ex_go;
      if (!freeze) begin
        if (ex_adv) begin
          exmem_c     <= idex_c;
          exmem_pc    <= idex_pc;
          exmem_pcn   <= idex_pcn;
          exmem_raw   <= idex_raw;
          exmem_comp  <= idex_comp;
          exmem_res   <= ex_res;
          exmem_a     <= idex_c.csr_imm && idex_c.csr ? idex_imm : ex_a;
          exmem_b     <= ex_b;
          exmem_addr  <= agu;
          exmem_tval  <= idex_tval;
          exmem_misal <= ex_misal;
          exmem_tcm   <= ex_rom || ex_itcm || ex_dtcm;
          exmem_rom   <= ex_rom;
          exmem_peri  <= ex_peri;
          exmem_pmpf  <= !ex_pmp_ok;
          exmem_dbg   <= idex_dbg;
          exmem_itcm  <= ex_itcm;
          exmem_lr    <= ex_is_lr;
          exmem_sc    <= ex_is_sc;
          exmem_dtcm  <= ex_dtcm;
        end
      end

      // ---------------- MEM cycle counter
      if (freeze && !mem_trap) mem_cyc_q <= mem_cyc_q + 6'd1;
      else                     mem_cyc_q <= '0;

      // ---------------- peripheral request / ack (registered both ways)
      if (p_req_q) begin
        if (p_ack_i || p_err_i) begin
          p_req_q   <= 1'b0;
          p_ack_q   <= 1'b1;
          p_err_q   <= p_err_i;
          p_rdata_q <= p_rdata_i;
        end
      end else if (exmem_v && mem_peri && mem_c0 && !mem_trap) begin
        p_req_q <= 1'b1;
        p_ack_q <= 1'b0;
        p_err_q <= 1'b0;
      end else if (!freeze) begin
        p_ack_q <= 1'b0;
      end

      // ---------------- LR/SC, AMO
      if (mem_trap) resv_v_q <= 1'b0;
      else if (mem_retire && is_lr) begin resv_v_q <= 1'b1; resv_a_q <= exmem_addr[31:2]; end
      else if (mem_retire && is_sc) resv_v_q <= 1'b0;
      if (exmem_v && is_amo_rmw && mem_c0) begin
        amo_old_q <= d_rdata_i;
        amo_new_q <= amo_new;
      end

      // ---------------- MEM/WB (held while MEM is busy)
      if (!freeze || mem_trap) begin
        memwb_v     <= mem_retire;
        memwb_rd    <= exmem_c.rd;
        memwb_rd_we <= mem_retire && exmem_c.rd_we && exmem_c.rd != 5'd0;
        memwb_res   <= mem_res;
      end
    end
  end

  // =====================================================================
  // WB
  // =====================================================================
  assign wb_we    = memwb_v && memwb_rd_we;
  assign wb_rd    = memwb_rd;
  assign wb_wdata = memwb_res;

  // =====================================================================
  // Retire trace (taken from MEM at the retire edge, registered)
  // =====================================================================
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      tr_valid_o <= 1'b0; tr_trap_o <= 1'b0;
    end else begin
      tr_valid_o      <= mem_retire;
      tr_priv_o       <= priv;
      tr_pc_o         <= exmem_pc;
      tr_insn_o       <= exmem_raw;
      tr_compressed_o <= exmem_comp;
      tr_rd_o         <= exmem_c.rd;
      tr_rd_we_o      <= exmem_c.rd_we && exmem_c.rd != 5'd0;
      tr_rd_wdata_o   <= mem_res;
      tr_mem_re_o     <= mem_ld || is_amo_rmw;
      tr_mem_we_o     <= d_we || (mem_peri && mem_st);
      tr_mem_addr_o   <= exmem_addr;
      tr_mem_wdata_o  <= is_amo_rmw ? amo_new_q : is_sc ? exmem_b : exmem_b;
      tr_mem_size_o   <= exmem_c.size;
      tr_trap_o       <= mem_trap;
      tr_trap_cause_o <= nmi_now ? 32'h8000_0000 : {irq_now, 26'h0, irq_now ? irq_cause : exc_cause};
    end
  end
  assign dbg_pc_o = exmem_pc;

  logic unused;
  assign unused = ^{idex_tval, mseccfg[2]};
endmodule
