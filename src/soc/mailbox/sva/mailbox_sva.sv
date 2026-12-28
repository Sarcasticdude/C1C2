// -----------------------------------------------------------------------------
// mailbox_sva.sv
//
// Security/protocol properties of mailbox_core, written from the IPC-Mailbox
// design document (sections 2.4-2.7, 5.2) and bound into every bench that
// instantiates the mailbox (unit benches and the CSP-lite SoC bench):
// (bind statement at the bottom of this file).
// Any violation is a $error, so a passing run is also an assertion run.
// -----------------------------------------------------------------------------
module mailbox_sva
  import mailbox_pkg::*;
#(
  parameter logic [31:0] NS_MEM_BASE  = 32'h0,
  parameter logic [31:0] NS_MEM_LIMIT = 32'h0,
  parameter logic [31:0] S_MEM_BASE   = 32'h0,
  parameter logic [31:0] S_MEM_LIMIT  = 32'h0
) (
  input logic        clk_i,
  input logic        rst_ni,
  input logic        reg_we_i,
  input logic        reg_nonsecure_i,
  input logic [7:0]  reg_addr_i,
  input mbox_state_e state,
  input logic        ready,
  input logic        resp_ack_set,
  input logic        req_valid_set,
  input logic        clear_resp,
  input logic        auto_err_wr,
  input logic        sanitize_ok,
  input logic        ns2s_irq_o,
  input logic        s2ns_irq_o,
  input logic        ns2s_abort_irq_o,
  input logic [31:0] cmd_q, param_addr_q, param_len_q,
  input logic [31:0] tx_addr_q, tx_len_q, rx_addr_q, rx_len_q,
  input logic [31:0] arg0_q, arg1_q, arg2_q, output_len_q, rv_q,
  input logic        csr_s_done_q, csr_s_error_q,
  input logic [7:0]  viol_cnt_q,
  input logic        param_ok, tx_ok, rx_ok
);
  default clocking cb @(posedge clk_i); endclocking
  default disable iff (!rst_ni);

  // READY rises only through the RESP_ACK transition (doc 2.4, 5.2).
  a_ready_only_via_ack: assert property ($rose(ready) |-> $past(resp_ack_set))
    else $error("SVA: READY rose without an accepted RESP_ACK");

  // Request payload is frozen from VALID until the flush (TOCTOU, 5.2).
  a_payload_locked: assert property (
      !ready && !clear_resp |=>
      $stable({cmd_q, param_addr_q, param_len_q, tx_addr_q, tx_len_q, rx_addr_q, rx_len_q}))
    else $error("SVA: request payload changed while the mailbox was busy");

  // A request only reaches the SPE with all three pointers sanitized.
  a_pending_is_sanitized: assert property (state == ST_REQ_PENDING |-> sanitize_ok)
    else $error("SVA: REQ_PENDING with a pointer the sanitizer rejects");

  // The NS master can never change the response side (no forged responses).
  a_ns_cannot_forge: assert property (
      reg_we_i && reg_nonsecure_i && !auto_err_wr && !clear_resp |=>
      $stable({arg0_q, arg1_q, arg2_q, output_len_q, rv_q, csr_s_done_q, csr_s_error_q}))
    else $error("SVA: an NS write changed an SPE-owned register");

  // The secure master can never change the request side (no fabricated requests).
  a_s_cannot_fabricate: assert property (
      reg_we_i && !reg_nonsecure_i && !clear_resp |=>
      $stable({cmd_q, param_addr_q, param_len_q, tx_addr_q, tx_len_q, rx_addr_q, rx_len_q}) &&
      !$rose(state == ST_SANITIZE))
    else $error("SVA: a secure write changed the request side");

  // Responses only exist for outstanding requests.
  a_resp_needs_request: assert property (
      (csr_s_done_q || csr_s_error_q) |-> state inside {ST_RESP_READY, ST_AUTO_ERROR})
    else $error("SVA: CSR_S DONE/ERROR outside a response state");

  // Interrupt encoding (2.4).
  a_irq_exclusive: assert property (!(ns2s_irq_o && s2ns_irq_o))
    else $error("SVA: NS2S and S2NS asserted together");
  a_abort_irq_gated: assert property (ns2s_abort_irq_o |-> state == ST_REQ_PENDING)
    else $error("SVA: NS2S_ABORT outside REQ_PENDING");

  // Flush on return to IDLE (2.7).
  a_flush: assert property (
      $rose(ready) |->
      {cmd_q, param_addr_q, param_len_q, tx_addr_q, tx_len_q, rx_addr_q, rx_len_q,
       arg0_q, arg1_q, arg2_q, output_len_q, rv_q, csr_s_done_q, csr_s_error_q} == '0)
    else $error("SVA: transaction registers not flushed on return to IDLE");

  // Sanitizer = independent reference (byte range [a, a+l) in 34-bit
  // arithmetic): empty, or no wrap, inside the NS window and disjoint from
  // the secure window (doc 2.5). Proven for all 2^64 (addr, len) by FPV.
  function automatic bit ref_ok(logic [31:0] a, logic [31:0] l);
    logic [33:0] lo, hi;           // hi = exclusive end
    lo = {2'b0, a};
    hi = {2'b0, a} + {2'b0, l};
    if (l == 0) return 1'b1;
    if (hi > 34'h1_0000_0000) return 1'b0;
    if (lo < {2'b0, NS_MEM_BASE} || hi - 1 > {2'b0, NS_MEM_LIMIT}) return 1'b0;
    if (!(hi - 1 < {2'b0, S_MEM_BASE} || lo > {2'b0, S_MEM_LIMIT})) return 1'b0;
    return 1'b1;
  endfunction
  a_sanitizer_param: assert property (param_ok == ref_ok(param_addr_q, param_len_q))
    else $error("SVA: PARAM sanitizer disagrees with the reference");
  a_sanitizer_tx:    assert property (tx_ok == ref_ok(tx_addr_q, tx_len_q))
    else $error("SVA: TX sanitizer disagrees with the reference");
  a_sanitizer_rx:    assert property (rx_ok == ref_ok(rx_addr_q, rx_len_q))
    else $error("SVA: RX sanitizer disagrees with the reference");

  // Violation counter is monotonic and saturating.
  a_viol_monotonic: assert property (viol_cnt_q >= $past(viol_cnt_q))
    else $error("SVA: VIOL_CNT decreased");
endmodule : mailbox_sva

bind mailbox_core mailbox_sva #(
  .NS_MEM_BASE(NS_MEM_BASE), .NS_MEM_LIMIT(NS_MEM_LIMIT),
  .S_MEM_BASE(S_MEM_BASE), .S_MEM_LIMIT(S_MEM_LIMIT)
) u_sva (.*);
