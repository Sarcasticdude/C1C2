// -----------------------------------------------------------------------------
// mailbox_core.sv
//
// Bus-agnostic secure/non-secure mailbox core.
//
// This module contains ALL of the mailbox's actual behavior - register
// storage, ownership checks, protocol-state gating, the security-violation
// counter, the address sanitizer instances, and the FSM - with NO knowledge
// of what bus sits in front of it. It talks to the outside world through a
// tiny generic register-bus interface (reg_addr_i / reg_wdata_i / reg_we_i /
// reg_rdata_o / reg_nonsecure_i) instead of Wishbone signals directly.
//
// To use this core on a given bus, write a thin wrapper (see mailbox_top.sv
// for the Wishbone one) whose ONLY job is:
//   1. Fully qualify each transaction per that bus's protocol rules
//      (handshake, byte-enables/alignment, wait states, ack/err generation,
//      etc.) and drive reg_we_i as a single-cycle pulse only when a write is
//      completely legal at reg_addr_i/reg_wdata_i.
//   2. Drive reg_nonsecure_i from that bus's trusted security-attribution
//      sideband for the transaction currently being presented.
//   3. Register/forward reg_rdata_o back onto the bus's read-data path
//      (this core drives it combinationally off reg_addr_i).
// No bus-specific register/FSM/security logic belongs in the wrapper - if
// you find yourself adding any there, it probably belongs here instead.
//
// SECURITY QUALIFIER (reg_nonsecure_i):
//   This core has no native concept of per-transaction security attribution,
//   so it requires the wrapper to supply one, analogous to AMBA5's HNONSEC
//   or a PSA/TrustZone bus fabric's security-attribution tag. Ultimately
//   this MUST be derived by the wrapper from something the trusted bus
//   fabric/interconnect asserts based on the identity of the requesting bus
//   master (e.g. fixed wiring per master port, or a Security Attribution
//   Unit), NEVER from software or from either core itself - otherwise a
//   compromised NSPE could simply claim to be secure and this entire
//   module's access control is void. If your interconnect instead gives
//   each core a dedicated physical target port, the wrapper can instantiate
//   two ports (one hardwired nonsecure=1, one hardwired nonsecure=0) both
//   feeding this same core; the security guarantee is then structural
//   rather than signal-based, which is the stronger option if available.
// -----------------------------------------------------------------------------
module mailbox_core
  import mailbox_pkg::*;
#(
  parameter logic [31:0] NS_MEM_BASE  = 32'h1000_0000,
  parameter logic [31:0] NS_MEM_LIMIT = 32'h1FFF_FFFF,
  parameter logic [31:0] S_MEM_BASE   = 32'h2000_0000,
  parameter logic [31:0] S_MEM_LIMIT  = 32'h2FFF_FFFF
) (
  input  logic        clk_i,
  input  logic        rst_ni,

  // ---------------------------------------------------------------
  // Generic bus-agnostic register interface (see header comment).
  // ---------------------------------------------------------------
  input  logic [7:0]  reg_addr_i,      // register address, byte-addressed/word-aligned
  input  logic [31:0] reg_wdata_i,     // write data, qualified by reg_we_i
  output logic [31:0] reg_rdata_o,     // combinational readback for reg_addr_i

  // 1-cycle pulse: the wrapper asserts this iff a fully protocol-legal,
  // full-word write is landing THIS cycle at reg_addr_i/reg_wdata_i. The
  // core performs no alignment/byte-enable/handshake checking of its own -
  // that is entirely the wrapper's responsibility.
  input  logic         reg_we_i,

  // Trusted security qualifier for reg_we_i's transaction.
  // 1 = requesting master is non-secure, 0 = secure.
  input  logic         reg_nonsecure_i,

  // ---------------------------------------------------------------
  // Interrupts to the platform PLIC
  // ---------------------------------------------------------------
  output logic         ns2s_irq_o, // request pending: non-secure -> secure
  output logic         s2ns_irq_o, // response available: secure -> non-secure

  // Level: NS has requested (advisory only, see mailbox_fsm.sv/README)
  // abort of the currently outstanding request. Separate from ns2s_irq_o so
  // "there's a new request" and "NS wants to abort the request already in
  // flight" are distinguishable without SPE having to poll CSR_NS.ABORT.
  output logic         ns2s_abort_irq_o,

  // Hardware-only, one-cycle pulse: fires the cycle NS's CSR_NS.RESP_ACK
  // write is accepted and the mailbox returns to IDLE (READY=1 the next
  // cycle). This is informational only - CSR_NS.READY itself is never
  // software-settable, this is just a tap on the hardware event that makes
  // it go high, for integrators who want to observe "NS has read the
  // response" outside of polling CSR_NS.READY (e.g. an audit log entry).
  output logic         resp_read_done_o
);

  // =====================================================================
  // Storage registers
  // =====================================================================
  logic [31:0] cmd_q, param_addr_q, param_len_q;
  logic [31:0] tx_addr_q, tx_len_q, rx_addr_q, rx_len_q;
  logic [31:0] arg0_q, arg1_q, arg2_q;
  logic [31:0] output_len_q, rv_q;
  logic        csr_s_done_q, csr_s_error_q;
  logic [7:0]  viol_cnt_q;

  // =====================================================================
  // FSM / protocol status
  // =====================================================================
  mbox_state_e state;
  logic        ready, abort_latched;
  logic        auto_err_wr, clear_resp;
  logic        req_valid_set, req_abort_set, resp_ack_set;
  logic        s_done_set, s_error_set;
  logic        sanitize_ok;

  // =====================================================================
  // Register address (generic bus already delivered a fully-qualified
  // write pulse; no alignment/byte-lane checking happens here, that is
  // the wrapper's job)
  // =====================================================================
  logic [7:0] waddr;
  assign waddr = reg_addr_i;

  logic wr_ok; // this cycle is a legal (per the wrapper) register write
  assign wr_ok = reg_we_i;

  // =====================================================================
  // Ownership + protocol-state gated write enables
  // =====================================================================

  // NS-owned request payload: writable only by the non-secure master, and
  // only while the mailbox is READY (idle). Once VALID is accepted, ready
  // drops on the very next cycle, so the SPE can safely read these while
  // the request is outstanding without the NSPE being able to mutate them
  // out from under it (a classic TOCTOU hole this closes).
  logic ns_payload_we;
  assign ns_payload_we = wr_ok && reg_nonsecure_i && ready;

  logic we_cmd, we_param_addr, we_param_len, we_tx_addr, we_tx_len;
  logic we_rx_addr, we_rx_len;
  assign we_cmd        = ns_payload_we && (waddr == REG_CMD);
  assign we_param_addr = ns_payload_we && (waddr == REG_PARAM_ADDR);
  assign we_param_len  = ns_payload_we && (waddr == REG_PARAM_LEN);
  assign we_tx_addr    = ns_payload_we && (waddr == REG_TX_ADDR);
  assign we_tx_len     = ns_payload_we && (waddr == REG_TX_LEN);
  assign we_rx_addr    = ns_payload_we && (waddr == REG_RX_ADDR);
  assign we_rx_len     = ns_payload_we && (waddr == REG_RX_LEN);

  // NS-owned control register (CSR_NS): the write is always accepted
  // (acked) by the wrapper for the NS master so it never stalls the core;
  // whether a given bit actually does anything is gated per-bit against
  // current FSM state.
  logic ns_csr_ns_wr;
  assign ns_csr_ns_wr = wr_ok && reg_nonsecure_i && (waddr == REG_CSR_NS);
  assign req_valid_set = ns_csr_ns_wr && reg_wdata_i[CSR_NS_VALID]    && ready;
  assign req_abort_set = ns_csr_ns_wr && reg_wdata_i[CSR_NS_ABORT] && !ready;
  assign resp_ack_set  = ns_csr_ns_wr && reg_wdata_i[CSR_NS_RESP_ACK] && (state == ST_RESP_READY);

  // SPE-owned response registers: writable only by the secure master, and
  // only while a request is actually outstanding (REQ_PENDING), so a stray
  // or malicious write can't fabricate a response the NSPE was never sent.
  logic spe_status_we;
  assign spe_status_we = wr_ok && !reg_nonsecure_i && (state == ST_REQ_PENDING);

  logic spe_csr_s_wr, we_output_len, we_rv, we_arg0, we_arg1, we_arg2;
  assign spe_csr_s_wr  = spe_status_we && (waddr == REG_CSR_S);
  assign s_done_set    = spe_csr_s_wr && reg_wdata_i[CSR_S_DONE];
  assign s_error_set   = spe_csr_s_wr && reg_wdata_i[CSR_S_ERROR];
  assign we_output_len = spe_status_we && (waddr == REG_OUTPUT_LEN);
  assign we_rv         = spe_status_we && (waddr == REG_RV);
  assign we_arg0       = spe_status_we && (waddr == REG_ARG0);
  assign we_arg1       = spe_status_we && (waddr == REG_ARG1);
  assign we_arg2       = spe_status_we && (waddr == REG_ARG2);

  // =====================================================================
  // Security / protocol violation detection (audit only - the write is
  // already blocked by construction above; this just counts the attempts)
  // =====================================================================
  logic viol_ns_to_s_owned, viol_spe_to_ns_owned;
  logic viol_ns_payload_wrong_state, viol_spe_status_wrong_state;
  logic sec_viol;

  assign viol_ns_to_s_owned =
    wr_ok && reg_nonsecure_i &&
    ((waddr == REG_CSR_S) || (waddr == REG_OUTPUT_LEN) || (waddr == REG_RV) ||
     (waddr == REG_ARG0)  || (waddr == REG_ARG1)       || (waddr == REG_ARG2));

  assign viol_spe_to_ns_owned =
    wr_ok && !reg_nonsecure_i &&
    ((waddr == REG_CSR_NS)     || (waddr == REG_CMD)       ||
     (waddr == REG_PARAM_ADDR) || (waddr == REG_PARAM_LEN) ||
     (waddr == REG_TX_ADDR)    || (waddr == REG_TX_LEN)    ||
     (waddr == REG_RX_ADDR)    || (waddr == REG_RX_LEN));

  assign viol_ns_payload_wrong_state =
    wr_ok && reg_nonsecure_i && !ready &&
    ((waddr == REG_CMD)        || (waddr == REG_PARAM_ADDR) ||
    (waddr == REG_PARAM_LEN)  || (waddr == REG_TX_ADDR)    ||
    (waddr == REG_TX_LEN)     || (waddr == REG_RX_ADDR)    ||
    (waddr == REG_RX_LEN));

  assign viol_spe_status_wrong_state =
    wr_ok && !reg_nonsecure_i && (state != ST_REQ_PENDING) &&
    ((waddr == REG_CSR_S) || (waddr == REG_OUTPUT_LEN) || (waddr == REG_RV) ||
     (waddr == REG_ARG0)  || (waddr == REG_ARG1)       || (waddr == REG_ARG2));

  assign sec_viol = viol_ns_to_s_owned          || viol_spe_to_ns_owned ||
                     viol_ns_payload_wrong_state || viol_spe_status_wrong_state;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni)                                 viol_cnt_q <= 8'd0;
    else if (sec_viol && (viol_cnt_q != 8'hFF))  viol_cnt_q <= viol_cnt_q + 8'd1;
  end

  // =====================================================================
  // Request payload storage. All transaction registers are flushed when
  // RESP_ACK returns the mailbox to IDLE.
  // =====================================================================
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      cmd_q        <= '0;
      param_addr_q <= '0;
      param_len_q  <= '0;
      tx_addr_q    <= '0;
      tx_len_q     <= '0;
      rx_addr_q    <= '0;
      rx_len_q     <= '0;
    end else if (clear_resp) begin
      cmd_q        <= '0;
      param_addr_q <= '0;
      param_len_q  <= '0;
      tx_addr_q    <= '0;
      tx_len_q     <= '0;
      rx_addr_q    <= '0;
      rx_len_q     <= '0;
    end else begin
      if (we_cmd)        cmd_q        <= reg_wdata_i;
      if (we_param_addr) param_addr_q <= reg_wdata_i;
      if (we_param_len)  param_len_q  <= reg_wdata_i;
      if (we_tx_addr)    tx_addr_q    <= reg_wdata_i;
      if (we_tx_len)     tx_len_q     <= reg_wdata_i;
      if (we_rx_addr)    rx_addr_q    <= reg_wdata_i;
      if (we_rx_len)     rx_len_q     <= reg_wdata_i;
    end
  end

  // =====================================================================
  // Response storage (SPE-owned ARG0/ARG1/ARG2 and response registers), plus
  // the FSM's own auto-error path and the return-to-idle clear.
  // =====================================================================
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      arg0_q       <= '0;
      arg1_q       <= '0;
      arg2_q       <= '0;
      csr_s_done_q  <= 1'b0;
      csr_s_error_q <= 1'b0;
      output_len_q  <= 32'd0;
      rv_q          <= 32'd0;
    end else if (clear_resp) begin
      arg0_q       <= '0;
      arg1_q       <= '0;
      arg2_q       <= '0;
      csr_s_done_q  <= 1'b0;
      csr_s_error_q <= 1'b0;
      output_len_q  <= 32'd0;
      rv_q          <= 32'd0;
    end else if (auto_err_wr) begin
      csr_s_done_q  <= 1'b0;
      csr_s_error_q <= 1'b1;
      output_len_q  <= 32'd0;
      rv_q          <= RV_ERR_BAD_ARGS;
    end else begin
      if (spe_csr_s_wr) begin
        csr_s_done_q  <= reg_wdata_i[CSR_S_DONE];
        csr_s_error_q <= reg_wdata_i[CSR_S_ERROR];
      end
      if (we_arg0)       arg0_q       <= reg_wdata_i;
      if (we_arg1)       arg1_q       <= reg_wdata_i;
      if (we_arg2)       arg2_q       <= reg_wdata_i;
      if (we_output_len) output_len_q <= reg_wdata_i;
      if (we_rv)         rv_q         <= reg_wdata_i;
    end
  end

  // =====================================================================
  // Hardware address sanitizer (one instance per pointer/length pair)
  // =====================================================================
  logic param_ok, tx_ok, rx_ok;

  mailbox_addr_check #(
    .NS_MEM_BASE (NS_MEM_BASE), .NS_MEM_LIMIT (NS_MEM_LIMIT),
    .S_MEM_BASE  (S_MEM_BASE),  .S_MEM_LIMIT  (S_MEM_LIMIT)
  ) u_check_param (
    .addr (param_addr_q),
    .len  (param_len_q),
    .ok   (param_ok)
  );

  mailbox_addr_check #(
    .NS_MEM_BASE (NS_MEM_BASE), .NS_MEM_LIMIT (NS_MEM_LIMIT),
    .S_MEM_BASE  (S_MEM_BASE),  .S_MEM_LIMIT  (S_MEM_LIMIT)
  ) u_check_tx (
    .addr (tx_addr_q),
    .len  (tx_len_q),
    .ok   (tx_ok)
  );

  mailbox_addr_check #(
    .NS_MEM_BASE (NS_MEM_BASE), .NS_MEM_LIMIT (NS_MEM_LIMIT),
    .S_MEM_BASE  (S_MEM_BASE),  .S_MEM_LIMIT  (S_MEM_LIMIT)
  ) u_check_rx (
    .addr (rx_addr_q),
    .len  (rx_len_q),
    .ok   (rx_ok)
  );

  assign sanitize_ok = param_ok && tx_ok && rx_ok;

  // =====================================================================
  // Protocol FSM
  // =====================================================================
  mailbox_fsm u_fsm (
    .clk_i           (clk_i),
    .rst_ni          (rst_ni),
    .req_valid_set_i (req_valid_set),
    .req_abort_set_i (req_abort_set),
    .resp_ack_set_i  (resp_ack_set),
    .s_done_set_i    (s_done_set),
    .s_error_set_i   (s_error_set),
    .sanitize_ok_i   (sanitize_ok),
    .auto_err_wr_o   (auto_err_wr),
    .clear_resp_o    (clear_resp),
    .abort_latched_o (abort_latched),
    .state_o         (state),
    .ready_o         (ready),
    .ns2s_irq_o      (ns2s_irq_o),
    .s2ns_irq_o      (s2ns_irq_o),
    .ns2s_abort_irq_o(ns2s_abort_irq_o),
    .resp_read_done_o(resp_read_done_o)
  );

  // =====================================================================
  // Read data mux. Both masters may read every register: the mailbox
  // registers only ever hold pointers/lengths/status codes, never the
  // payload bytes themselves (the plaintext at TX_ADDR and the ciphertext
  // the SPE produces at RX_ADDR both flow directly over the shared bus,
  // NS RAM <-> SPE, entirely outside this module), so open reads do not
  // create a confidentiality leak.
  // =====================================================================
  logic [31:0] csr_ns_rd, csr_s_rd;

  // bit0 = VALID readback (1 while a request/response is outstanding, i.e. ~READY),
  // bit1 = READY, bit2 = ABORT latch, bit3 = RESP_ACK (W1P, always reads 0)
  assign csr_ns_rd = {28'd0, 1'b0, abort_latched, ready, ~ready};
  assign csr_s_rd  = {30'd0, csr_s_error_q, csr_s_done_q};

  always_comb begin
    unique case (waddr)
      REG_CSR_NS:     reg_rdata_o = csr_ns_rd;
      REG_CMD:        reg_rdata_o = cmd_q;
      REG_PARAM_ADDR: reg_rdata_o = param_addr_q;
      REG_PARAM_LEN:  reg_rdata_o = param_len_q;
      REG_TX_ADDR:    reg_rdata_o = tx_addr_q;
      REG_TX_LEN:     reg_rdata_o = tx_len_q;
      REG_RX_ADDR:    reg_rdata_o = rx_addr_q;
      REG_RX_LEN:     reg_rdata_o = rx_len_q;
      REG_ARG0:       reg_rdata_o = arg0_q;
      REG_ARG1:       reg_rdata_o = arg1_q;
      REG_ARG2:       reg_rdata_o = arg2_q;
      REG_CSR_S:      reg_rdata_o = csr_s_rd;
      REG_OUTPUT_LEN: reg_rdata_o = output_len_q;
      REG_RV:         reg_rdata_o = rv_q;
      REG_VIOL_CNT:   reg_rdata_o = {24'd0, viol_cnt_q};
      default:        reg_rdata_o = 32'd0;
    endcase
  end

endmodule : mailbox_core
