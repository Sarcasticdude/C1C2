// c1v2_csr: machine/user CSRs, trap entry/return, counters, PMP and
// Smepmp configuration registers, Zkr seed (backed by the C1 TRNG), and
// the SCC countermeasure state: shadowed security CSRs, alerts, NMI,
// crash dump, dummy-instruction controls.
//
// All accesses happen in MEM, from registered EX/MEM values. The core folds
// illegal_o into its trap decision and asserts commit_i only for an access
// that is not trapped; nothing here changes unless commit_i / trap_i /
// nmi_take_i / mret_i / mnret_i is set.
//
// Shadowed state (SCC-CM-03, SCC-PMP-05): privilege, mstatus fields, mtvec,
// mseccfg, every pmpcfg / pmpaddr, cpuctrl and mnstatus are held in one
// record `pr_q` whose next value pr_d also goes, complemented, into `sh_q`.
// pr_q ^ sh_q must be all ones; any other value raises the fatal alert.
module c1v2_csr
  import c1v2_pkg::*;
#(
    parameter bit          HAS_ZKR    = 1'b1,
    parameter bit          HAS_SHADOW = 1'b1,
    parameter logic [31:0] MIMPID     = 32'h0000_0200,  // "C1 v2"
    parameter int          PMP_N      = 16
)(
    input  logic        clk,
    input  logic        rst_n,

    // ---- CSR instruction in MEM
    input  logic        acc_i,         // a CSR instruction is in MEM (first cycle)
    input  logic [11:0] addr_i,
    input  csr_op_e     op_i,
    input  logic        wr_i,          // instruction writes (csrrw, or rs1/zimm != 0)
    input  logic        rd_i,          // instruction reads
    input  logic [31:0] wdata_i,       // rs1 value or zimm
    input  logic        commit_i,      // access is not trapped: perform it
    output logic [31:0] rdata_o,
    output logic        illegal_o,     // access is illegal (address, privilege, RO write)
    output logic        flush_o,       // write needs the younger instructions refetched

    // ---- trap / return (from MEM)
    input  logic        trap_i,
    input  logic        trap_irq_i,
    input  logic [4:0]  trap_cause_i,
    input  logic [31:0] trap_pc_i,
    input  logic [31:0] trap_tval_i,
    input  logic        mret_i,
    input  logic        nmi_take_i,    // take the pending NMI (instead of trap_i)
    input  logic        mnret_i,
    output logic [31:0] trap_target_o, // valid the cycle trap_i is set
    output logic [31:0] mret_target_o,
    output logic [31:0] mnret_target_o,

    // ---- events
    input  logic        retire_i,      // one instruction retired this cycle

    // ---- interrupts
    input  logic        irq_ext_i,
    input  logic        irq_timer_i,
    input  logic        irq_soft_i,
    output logic        irq_pending_o, // registered: an enabled interrupt is pending
    output logic [4:0]  irq_cause_o,
    input  logic        nmi_i,         // NMI request (level; edge-detected here)
    output logic        nmi_pending_o, // registered: an enabled NMI is pending

    // ---- state to the pipeline
    output logic [1:0]  priv_o,
    output logic [1:0]  dpriv_o,       // effective privilege for loads/stores (MPRV)
    output logic        tw_o,
    output logic [31:0] cpuctrl_o,
    output logic [7:0]  pmpcfg_o  [PMP_N],
    output logic [31:0] pmpaddr_o [PMP_N],
    output logic [2:0]  mseccfg_o,     // {RLB, MMWP, MML}
    output logic        dseed_we_o,    // write to the dummy-instruction LFSR seed
    output logic [31:0] dseed_o,

    // ---- debug (RISC-V debug spec 0.13 core side)
    input  logic        dmode_i,       // core is halted in debug mode
    input  logic        dbg_enter_i,   // enter debug mode (instead of trap_i)
    input  logic [2:0]  dbg_cause_i,   // dcsr.cause: 1 ebreak, 3 haltreq, 4 step
    input  logic        dbg_resume_i,  // leave debug mode
    output logic [31:0] dpc_o,
    output logic        dcsr_step_o, dcsr_stepie_o, dcsr_ebreakm_o, dcsr_ebreaku_o,

    // ---- countermeasures
    input  logic        pc_err_i,      // hardened-PC mismatch (core)
    input  logic        rf_err_i,      // register-file ECC error (core)
    output logic        alert_fatal_o,
    output logic        alert_recov_o
);
  // ------------------------------------------------------------- shadowed state
  typedef struct packed {
    logic [1:0]          priv;
    logic                mie, mpie, mprv, tw;
    logic [1:0]          mpp;
    logic [31:0]         mtvec;
    logic                mml, mmwp, rlb, useed, sseed;
    logic [31:0]         cpuctrl;
    logic                nmie;
    logic [1:0]          mnpp;
    logic [1:0]          dprv;      // dcsr.prv
    logic [PMP_N*8-1:0]  pmpcfg;
    logic [PMP_N*32-1:0] pmpaddr;
  } prot_t;

  prot_t pr_q, pr_d, sh_q;

  function automatic logic [7:0] cfg_of(input prot_t p, input int i);
    return p.pmpcfg[8*i +: 8];
  endfunction
  function automatic logic [31:0] addr_of(input prot_t p, input int i);
    return p.pmpaddr[32*i +: 32];
  endfunction

  // ------------------------------------------------------------- other state
  logic [31:0] mscratch_q, mepc_q, mtval_q;
  logic        mcause_irq_q;
  logic [30:0] mcause_q;            // fully writable (matches Spike)
  logic        meie_q, mtie_q, msie_q;
  logic [2:0]  mcounteren_q;        // IR, TM, CY
  logic [2:0]  mcountinhibit_q;     // IR, -, CY
  logic [63:0] mcycle_q, minstret_q;
  logic        meip_q, mtip_q, msip_q;
  logic [31:0] mnscratch_q, mnepc_q;
  logic [31:0] mncause_q;
  logic        nmi_d1_q, nmi_pend_q, fatal_nmi_done_q;
  logic [31:0] dpc_q, dscratch0_q, dscratch1_q;
  logic [2:0]  dcause_q;
  logic        debreakm_q, debreaku_q, dstepie_q, dstopcount_q, dstep_q;
  logic [31:0] dcsr;
  // dcsr: xdebugver 4, ebreakm, ebreaku, stepie, stopcount, cause, step, prv
  assign dcsr = {4'd4, 12'h0, debreakm_q, 2'b0, debreaku_q, dstepie_q, dstopcount_q, 1'b0,
                 dcause_q, 3'b0, dstep_q, pr_q.dprv};
  assign dpc_o = dpc_q;
  assign dcsr_step_o = dstep_q;
  assign dcsr_stepie_o = dstepie_q;
  assign dcsr_ebreakm_o = debreakm_q;
  assign dcsr_ebreaku_o = debreaku_q;

  assign priv_o    = pr_q.priv;
  assign dpriv_o   = (pr_q.mprv && pr_q.priv == PRIV_M) ? pr_q.mpp : pr_q.priv;
  assign tw_o      = pr_q.tw;
  assign cpuctrl_o = pr_q.cpuctrl;
  assign mseccfg_o = {pr_q.rlb, pr_q.mmwp, pr_q.mml};
  always_comb for (int i = 0; i < PMP_N; i++) begin
    pmpcfg_o[i]  = cfg_of(pr_q, i);
    pmpaddr_o[i] = addr_of(pr_q, i);
  end

  logic [31:0] mstatus;
  assign mstatus = {10'b0, pr_q.tw, 3'b0, pr_q.mprv, 4'b0, pr_q.mpp, 3'b0, pr_q.mpie, 3'b0,
                    pr_q.mie, 3'b0};
  logic [31:0] mip, mie, mnstatus;
  assign mip = {20'b0, meip_q, 3'b0, mtip_q, 3'b0, msip_q, 3'b0};
  assign mie = {20'b0, meie_q, 3'b0, mtie_q, 3'b0, msie_q, 3'b0};
  assign mnstatus = {19'b0, pr_q.mnpp, 7'b0, pr_q.nmie, 3'b0};

  // ------------------------------------------------------------- alerts
  logic        sh_err_q, fatal_q, recov_q;
  logic [3:0]  fatal_src_q;      // {trng?, rf, pc, shadow}
  logic        trng_dead;
  logic [31:0] secstat;
  assign secstat = {15'h0, trng_dead, 5'h0, fatal_src_q[2:0], 6'h0, recov_q, fatal_q};
  assign alert_fatal_o = fatal_q;
  assign alert_recov_o = recov_q;

  // ------------------------------------------------------------- seed / TRNG
  logic [31:0] seed_rdata;
  logic        seed_poll;
  assign seed_poll = acc_i && commit_i && wr_i && (addr_i == CSR_SEED);
  if (HAS_ZKR) begin : gen_zkr
    trng_zkr_seed_source u_trng (
        .clk_i(clk), .rst_ni(rst_n), .enable_i(1'b1), .zeroize_i(1'b0), .kill_i(1'b0),
        .poll_i(seed_poll), .seed_o(seed_rdata), .opst_o(), .startup_done_o(),
        .selftest_done_o(), .dead_o(trng_dead), .rct_fail_o(), .apt_fail_o(),
        .markov_fail_o(), .conditioner_fault_o(), .capture_enter_i(1'b0),
        .capture_exit_i(1'b0), .capture_ring_sel_i(5'd0), .capture_active_o(),
        .capture_bit_o(), .capture_valid_o(), .capture_ready_i(1'b0), .capture_loss_o());
  end else begin : gen_no_zkr
    assign seed_rdata = 32'h0;
    assign trng_dead  = 1'b0;
  end

  // ------------------------------------------------------------- crash dump
  // SCC-BOOT-05: last trap / NMI PC and cause, and the alert status, kept
  // across reset (no reset on these registers), readable after reboot.
  logic [31:0] crash_pc_q, crash_cause_q, crash_stat_q;
  always_ff @(posedge clk) begin
    if (trap_i || nmi_take_i) begin
      crash_pc_q    <= trap_pc_i;
      crash_cause_q <= nmi_take_i ? mncause_d() : {trap_irq_i, 26'h0, trap_cause_i};
    end
    if (fatal_q || recov_q) crash_stat_q <= secstat;
  end
  function automatic logic [31:0] mncause_d();
    return {1'b1, 30'h0, fatal_q && pr_q.cpuctrl[5]};   // 0: NMI pin, 1: fatal alert
  endfunction

  // ------------------------------------------------------------- read / legality
  logic        known, ro_addr, priv_ok, cnt_ok;
  logic [31:0] rval;
  logic [3:0]  pidx;
  assign pidx    = addr_i[3:0];
  assign ro_addr = (addr_i[11:10] == 2'b11);
  assign priv_ok = (pr_q.priv >= addr_i[9:8]);

  always_comb begin
    known  = 1'b1;
    cnt_ok = 1'b1;
    rval   = 32'h0;
    unique casez (addr_i)
      CSR_MSTATUS:       rval = mstatus;
      CSR_MSTATUSH:      rval = 32'h0;
      CSR_MISA:          rval = 32'h4010_1105;   // RV32 A C I M U
      CSR_MIE:           rval = mie;
      CSR_MTVEC:         rval = pr_q.mtvec;
      CSR_MCOUNTEREN:    rval = {29'h0, mcounteren_q};
      CSR_MCOUNTINHIBIT: rval = {29'h0, mcountinhibit_q[2], 1'b0, mcountinhibit_q[0]};
      CSR_MENVCFG, CSR_MENVCFGH: rval = 32'h0;
      CSR_MSCRATCH:      rval = mscratch_q;
      CSR_MEPC:          rval = mepc_q;
      CSR_MCAUSE:        rval = {mcause_irq_q, mcause_q};
      CSR_MTVAL:         rval = mtval_q;
      CSR_MIP:           rval = mip;
      12'h3A?: begin
        if (addr_i[3:0] < 4'd4) begin
          for (int k = 0; k < 4; k++) rval[8*k +: 8] = cfg_of(pr_q, 4*addr_i[1:0] + k);
        end else known = 1'b0;
      end
      12'h3B?:           rval = addr_of(pr_q, int'(pidx));
      CSR_MSECCFG:       rval = {22'h0, pr_q.sseed, pr_q.useed, 5'h0, pr_q.rlb, pr_q.mmwp, pr_q.mml};
      CSR_MSECCFGH:      rval = 32'h0;
      CSR_MNSCRATCH:     rval = mnscratch_q;
      CSR_MNEPC:         rval = mnepc_q;
      CSR_MNCAUSE:       rval = mncause_q;
      CSR_MNSTATUS:      rval = mnstatus;
      CSR_SEED: begin
        rval  = seed_rdata;
        // Zkr: write-form access only; U-mode needs mseccfg.USEED
        known = HAS_ZKR && wr_i && (pr_q.priv == PRIV_M || pr_q.useed);
      end
      CSR_DCSR:      begin rval = dcsr;        known = dmode_i; end
      CSR_DPC:       begin rval = dpc_q;       known = dmode_i; end
      CSR_DSCRATCH0: begin rval = dscratch0_q; known = dmode_i; end
      CSR_DSCRATCH1: begin rval = dscratch1_q; known = dmode_i; end
      CSR_CPUCTRL:       rval = pr_q.cpuctrl;
      CSR_SECSTAT:       rval = secstat;
      CSR_DSEED:         rval = 32'h0;            // write-only
      CSR_CRASH_PC:      rval = crash_pc_q;
      CSR_CRASH_CAUSE:   rval = crash_cause_q;
      CSR_CRASH_STAT:    rval = crash_stat_q;
      CSR_MCYCLE:        rval = mcycle_q[31:0];
      CSR_MCYCLEH:       rval = mcycle_q[63:32];
      CSR_MINSTRET:      rval = minstret_q[31:0];
      CSR_MINSTRETH:     rval = minstret_q[63:32];
      CSR_CYCLE:  begin rval = mcycle_q[31:0];    cnt_ok = (pr_q.priv == PRIV_M) || mcounteren_q[0]; end
      CSR_CYCLEH: begin rval = mcycle_q[63:32];   cnt_ok = (pr_q.priv == PRIV_M) || mcounteren_q[0]; end
      CSR_INSTRET:  begin rval = minstret_q[31:0];  cnt_ok = (pr_q.priv == PRIV_M) || mcounteren_q[2]; end
      CSR_INSTRETH: begin rval = minstret_q[63:32]; cnt_ok = (pr_q.priv == PRIV_M) || mcounteren_q[2]; end
      CSR_MVENDORID, CSR_MARCHID, CSR_MHARTID, CSR_MCONFIGPTR: rval = 32'h0;
      CSR_MIMPID:        rval = MIMPID;
      default: begin
        // mhpmcounter3..31(h), mhpmevent3..31: read-only zero
        if ((addr_i[11:5] == 7'b1011000 || addr_i[11:5] == 7'b1011100 ||
             addr_i[11:5] == 7'b0011001) && addr_i[4:0] >= 5'd3) rval = 32'h0;
        else known = 1'b0;
      end
    endcase
  end

  // crash-dump CSRs are read-only (custom range 0x7C0-0x7FF is RW by number)
  logic ro_custom;
  assign ro_custom = (addr_i == CSR_SECSTAT) || (addr_i == CSR_CRASH_PC) ||
                     (addr_i == CSR_CRASH_CAUSE) || (addr_i == CSR_CRASH_STAT);
  assign illegal_o = acc_i && (!known || !cnt_ok || !priv_ok || (wr_i && (ro_addr || ro_custom)));
  assign rdata_o   = rval;

  // ------------------------------------------------------------- write value
  logic [31:0] nval;
  always_comb begin
    unique case (op_i)
      CSR_RS:  nval = rval | wdata_i;
      CSR_RC:  nval = rval & ~wdata_i;
      default: nval = wdata_i;
    endcase
  end

  logic do_wr;
  assign do_wr = acc_i && commit_i && wr_i;
  assign dseed_we_o = do_wr && (addr_i == CSR_DSEED);
  assign dseed_o    = nval;

  // PMP write rules
  logic any_locked;
  always_comb begin
    any_locked = 1'b0;
    for (int i = 0; i < PMP_N; i++) any_locked |= pr_q.pmpcfg[8*i+7];
  end
  function automatic logic addr_locked(input int i, input prot_t p);
    if (p.rlb) return 1'b0;
    if (p.pmpcfg[8*i+7]) return 1'b1;
    if (i + 1 < PMP_N && p.pmpcfg[8*(i+1)+7] && p.pmpcfg[8*(i+1)+3 +: 2] == 2'b01) return 1'b1;
    return 1'b0;
  endfunction
  // Legalize one pmpcfg byte (WARL): bits 6:5 are zero; with MML=0 the
  // R=0/W=1 combination is reserved and W is dropped. Smepmp rule 2.c: with
  // MML=1 and RLB=0 a write that would add a locked rule with execute
  // permission, or a locked shared rule (R=0, W=1), is ignored -- except
  // RWX=111 (locked shared read-only). Same condition as Spike.
  function automatic logic [7:0] cfg_legal(input logic [7:0] nv, input logic [7:0] ov,
                                           input logic mml, input logic rlb);
    logic [7:0] v;
    logic r, w, x;
    v = {nv[7], 2'b00, nv[4:0]};
    if (!mml && v[1:0] == 2'b10) v[1] = 1'b0;
    {x, w, r} = v[2:0];
    if (!rlb && mml && v[7] && !(r && w && x) && (x || (w && !r))) return ov;
    return v;
  endfunction

  // ------------------------------------------------------------- shadowed next state
  always_comb begin
    pr_d = pr_q;
    if (dbg_enter_i) begin
      pr_d.dprv = pr_q.priv;
      pr_d.priv = PRIV_M;          // debug mode runs with machine privilege
    end else if (dbg_resume_i) begin
      pr_d.priv = pr_q.dprv;
      if (pr_q.dprv != PRIV_M) pr_d.mprv = 1'b0;
    end else if (nmi_take_i) begin
      pr_d.priv = PRIV_M;
      pr_d.mnpp = pr_q.priv;
      pr_d.nmie = 1'b0;
    end else if (trap_i) begin
      pr_d.priv = PRIV_M;
      pr_d.mpp  = pr_q.priv;
      pr_d.mpie = pr_q.mie;
      pr_d.mie  = 1'b0;
    end else if (mret_i) begin
      pr_d.priv = pr_q.mpp;
      pr_d.mie  = pr_q.mpie;
      pr_d.mpie = 1'b1;
      pr_d.mpp  = PRIV_U;
      if (pr_q.mpp != PRIV_M) pr_d.mprv = 1'b0;
    end else if (mnret_i) begin
      pr_d.priv = pr_q.mnpp;
      pr_d.mnpp = PRIV_U;
      pr_d.nmie = 1'b1;
      if (pr_q.mnpp != PRIV_M) pr_d.mprv = 1'b0;
    end else if (do_wr) begin
      unique casez (addr_i)
        CSR_MSTATUS: begin
          pr_d.mie  = nval[3];
          pr_d.mpie = nval[7];
          pr_d.mpp  = (nval[12:11] == PRIV_M) ? PRIV_M : PRIV_U;  // WARL: M or U
          pr_d.mprv = nval[17];
          pr_d.tw   = nval[21];
        end
        CSR_MTVEC:   pr_d.mtvec = {nval[31:2], 1'b0, nval[0]};  // direct / vectored
        CSR_DCSR:    pr_d.dprv  = (nval[1:0] == PRIV_M) ? PRIV_M : PRIV_U;
        // cpuctrl: [0] DIT, [1] dummy enable, [4:2] dummy rate, [5] NMI on fatal alert
        CSR_CPUCTRL: pr_d.cpuctrl = {26'h0, nval[5:0]};
        CSR_MNSTATUS: begin
          pr_d.nmie = nval[3] | pr_q.nmie;   // NMIE can be set, not cleared, by software
          pr_d.mnpp = (nval[12:11] == PRIV_M) ? PRIV_M : PRIV_U;
        end
        CSR_MSECCFG: begin
          // MML and MMWP are sticky; RLB can only be set while nothing is locked
          if (nval[0]) pr_d.mml  = 1'b1;
          if (nval[1]) pr_d.mmwp = 1'b1;
          if (!nval[2] || !any_locked || pr_q.rlb) pr_d.rlb = nval[2];
          pr_d.useed = nval[8];
          pr_d.sseed = 1'b0;   // no S-mode: SSEED is read-only zero (Zkr)
        end
        12'h3A?: if (addr_i[3:0] < 4'd4) begin
          for (int k = 0; k < 4; k++) begin
            automatic int e = 4 * addr_i[1:0] + k;
            if (!(pr_q.pmpcfg[8*e+7] && !pr_q.rlb))
              pr_d.pmpcfg[8*e +: 8] = cfg_legal(nval[8*k +: 8], cfg_of(pr_q, e), pr_q.mml, pr_q.rlb);
          end
        end
        12'h3B?: if (!addr_locked(int'(pidx), pr_q)) pr_d.pmpaddr[32*pidx +: 32] = nval;
        default: ;
      endcase
    end
  end

  localparam prot_t PR_RESET = '{priv: PRIV_M, mpp: PRIV_M, nmie: 1'b1, mnpp: PRIV_M,
                                 dprv: PRIV_M, default: '0};

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      pr_q <= PR_RESET;
      sh_q <= ~PR_RESET;
    end else begin
      pr_q <= pr_d;
      sh_q <= ~pr_d;
    end
  end

  // ------------------------------------------------------------- other sequential state
  logic [31:0] mip_en;
  assign mip_en = mip & mie;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      mscratch_q <= '0; mepc_q <= '0; mtval_q <= '0;
      mcause_irq_q <= 1'b0; mcause_q <= '0;
      meie_q <= 1'b0; mtie_q <= 1'b0; msie_q <= 1'b0;
      mcounteren_q <= '0; mcountinhibit_q <= '0;
      mcycle_q <= '0; minstret_q <= '0;
      meip_q <= 1'b0; mtip_q <= 1'b0; msip_q <= 1'b0;
      irq_pending_o <= 1'b0; irq_cause_o <= '0;
      mnscratch_q <= '0; mnepc_q <= '0; mncause_q <= '0;
      dpc_q <= '0; dscratch0_q <= '0; dscratch1_q <= '0; dcause_q <= '0;
      debreakm_q <= 1'b0; debreaku_q <= 1'b0; dstepie_q <= 1'b0; dstopcount_q <= 1'b0;
      dstep_q <= 1'b0;
      nmi_d1_q <= 1'b0; nmi_pend_q <= 1'b0; nmi_pending_o <= 1'b0; fatal_nmi_done_q <= 1'b0;
      sh_err_q <= 1'b0; fatal_q <= 1'b0; recov_q <= 1'b0; fatal_src_q <= '0;
    end else begin
      // interrupt inputs are registered once
      meip_q <= irq_ext_i;
      mtip_q <= irq_timer_i;
      msip_q <= irq_soft_i;
      irq_pending_o <= (mip_en != 32'h0) && (pr_q.priv != PRIV_M || pr_q.mie) &&
                       !trap_i && !mret_i && !nmi_take_i && !mnret_i;
      irq_cause_o   <= mip_en[11] ? 5'd11 : mip_en[3] ? 5'd3 : 5'd7;

      // NMI: rising edge of the pin, or the fatal alert once (if enabled)
      nmi_d1_q <= nmi_i;
      if (nmi_take_i) nmi_pend_q <= 1'b0;
      else if ((nmi_i && !nmi_d1_q) ||
               (fatal_q && pr_q.cpuctrl[5] && !fatal_nmi_done_q)) nmi_pend_q <= 1'b1;
      if (fatal_q && pr_q.cpuctrl[5]) fatal_nmi_done_q <= 1'b1;
      nmi_pending_o <= nmi_pend_q && pr_q.nmie && !nmi_take_i && !trap_i && !mnret_i;

      // alerts: shadow compare is registered, then latched
      sh_err_q <= HAS_SHADOW && ((pr_q ^ sh_q) != {$bits(prot_t){1'b1}});
      if (sh_err_q) begin fatal_q <= 1'b1; fatal_src_q[0] <= 1'b1; end
      if (pc_err_i) begin fatal_q <= 1'b1; fatal_src_q[1] <= 1'b1; end
      if (rf_err_i) begin fatal_q <= 1'b1; fatal_src_q[2] <= 1'b1; end
      if (trng_dead) recov_q <= 1'b1;

      // counters (a write in the same cycle wins); dcsr.stopcount stops them
      // in debug mode
      if (!mcountinhibit_q[0] && !(dmode_i && dstopcount_q)) mcycle_q <= mcycle_q + 64'd1;
      if (!mcountinhibit_q[2] && retire_i) minstret_q <= minstret_q + 64'd1;

      if (dbg_enter_i) begin
        dpc_q    <= {trap_pc_i[31:1], 1'b0};
        dcause_q <= dbg_cause_i;
      end else if (nmi_take_i) begin
        mnepc_q   <= {trap_pc_i[31:1], 1'b0};
        mncause_q <= mncause_d();
      end else if (trap_i) begin
        mepc_q       <= {trap_pc_i[31:1], 1'b0};
        mcause_irq_q <= trap_irq_i;
        mcause_q     <= {26'h0, trap_cause_i};
        mtval_q      <= trap_tval_i;
      end else if (do_wr) begin
        unique case (addr_i)
          CSR_MIE: begin meie_q <= nval[11]; mtie_q <= nval[7]; msie_q <= nval[3]; end
          CSR_MCOUNTEREN:    mcounteren_q <= nval[2:0];
          CSR_MCOUNTINHIBIT: mcountinhibit_q <= {nval[2], 1'b0, nval[0]};
          CSR_MSCRATCH:      mscratch_q <= nval;
          CSR_MEPC:          mepc_q <= {nval[31:1], 1'b0};
          CSR_MCAUSE: begin  mcause_irq_q <= nval[31]; mcause_q <= nval[30:0]; end
          CSR_MTVAL:         mtval_q <= nval;
          CSR_MNSCRATCH:     mnscratch_q <= nval;
          CSR_MNEPC:         mnepc_q <= {nval[31:1], 1'b0};
          CSR_MNCAUSE:       mncause_q <= nval;
          CSR_DCSR: begin
            debreakm_q <= nval[15]; debreaku_q <= nval[12]; dstepie_q <= nval[11];
            dstopcount_q <= nval[10]; dstep_q <= nval[2];
          end
          CSR_DPC:           dpc_q <= {nval[31:1], 1'b0};
          CSR_DSCRATCH0:     dscratch0_q <= nval;
          CSR_DSCRATCH1:     dscratch1_q <= nval;
          CSR_MCYCLE:        mcycle_q[31:0]    <= nval;
          CSR_MCYCLEH:       mcycle_q[63:32]   <= nval;
          // an instruction that writes minstret is not counted (spec 3.3.1)
          CSR_MINSTRET:      minstret_q[31:0]  <= nval;
          CSR_MINSTRETH:     minstret_q[63:32] <= nval;
          default: ;
        endcase
      end
    end
  end

  // Any CSR write refetches the younger instructions: PMP, MPRV, mtvec,
  // mstatus.MIE, cpuctrl all affect instructions already in the pipeline.
  assign flush_o = do_wr;

  // ------------------------------------------------------------- targets
  assign trap_target_o  = (pr_q.mtvec[0] && trap_irq_i) ?
                          {pr_q.mtvec[31:2], 2'b00} + {25'h0, trap_cause_i, 2'b00} :
                          {pr_q.mtvec[31:2], 2'b00};
  assign mret_target_o  = mepc_q;
  assign mnret_target_o = mnepc_q;
endmodule
