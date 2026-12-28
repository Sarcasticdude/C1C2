// -----------------------------------------------------------------------------
// mailbox_fsm.sv
//
// Protocol controller for the secure/non-secure mailbox. This is the only
// block that is allowed to change register ownership state; all of the write
// enables in mailbox_top are gated by ready_o/state_o coming from here,
// so the ownership handover between NSPE and SPE is enforced in one place.
//
//   IDLE ---VALID(NS)---> SANITIZE --ok--> REQ_PENDING --DONE/ERROR(SPE)--> RESP_READY --ACK(NS)--> IDLE
//                             |                                                 ^
//                             +--bad-------> AUTO_ERROR ------------------------+
//
// NS2S is a level interrupt held for the entire REQ_PENDING state (cleared the
// instant the SPE posts DONE/ERROR). S2NS is a level interrupt held for the
// entire RESP_READY state (cleared the instant NSPE acknowledges). Level
// interrupts are used instead of pulses so they are robust to whichever
// trigger mode (edge/level) the platform PLIC input is configured for, and so
// a core that is momentarily not servicing interrupts can't miss the event.
//
// NS2S_ABORT_INT is a third, separate level interrupt: NS requesting an
// abort (CSR_NS.ABORT=1, already latched into abort_q below exactly as
// before) is advisory only, so this interrupt means "NS is asking", never
// "NS may terminate the operation" - the FSM still does not touch
// REQ_PENDING on its own account when this asserts. It is intentionally
// gated to (state_q == ST_REQ_PENDING) && abort_q rather than being high for
// the whole REQ_PENDING state or for the whole abort_q lifetime, so it
// asserts only once an abort has genuinely been requested, and it is exactly
// as sticky as abort_q - repeated ABORT writes hold it asserted, they don't
// re-trigger or storm it. See mailbox_top.sv/README for the full writeup.
// -----------------------------------------------------------------------------
module mailbox_fsm
  import mailbox_pkg::*;
(
  input  logic clk_i,
  input  logic rst_ni,

  // Request-side events - already fully qualified (security + state) by the
  // caller, i.e. these pulse only when the corresponding write is legal.
  input  logic req_valid_set_i, // NS wrote CSR_NS.VALID=1 while READY
  input  logic req_abort_set_i, // NS wrote CSR_NS.ABORT=1 while a request is in flight
  input  logic resp_ack_set_i,  // NS wrote CSR_NS.RESP_ACK=1 while RESP_READY

  // Response-side events - already qualified by the caller (SPE + REQ_PENDING)
  input  logic s_done_set_i,    // SPE wrote CSR_S.DONE=1
  input  logic s_error_set_i,   // SPE wrote CSR_S.ERROR=1

  // Combinational sanitizer result over the currently-latched PARAM/TX/RX
  // pointers. Valid at all times; sampled by the FSM during ST_SANITIZE.
  input  logic sanitize_ok_i,

  // Controls back to the register file
  output logic        auto_err_wr_o,   // pulse: FSM itself writes CSR_S=ERROR/RV=BAD_ARGS
  output logic        clear_resp_o,    // pulse: flush all transaction registers
  output logic        abort_latched_o, // level: abort was requested for the current txn

  // Status + interrupts
  output mbox_state_e state_o,
  output logic        ready_o, // CSR_NS.READY - hardware-only, see assign below
  output logic        ns2s_irq_o,
  output logic        s2ns_irq_o,

  // Level interrupt: NS has requested an abort of the currently outstanding
  // request (CSR_NS.ABORT=1, latched into abort_q below) and that request is
  // still REQ_PENDING. This is a REQUEST notification only - see header
  // comment. It is NOT asserted in ST_SANITIZE/ST_AUTO_ERROR/ST_RESP_READY:
  // in the first two the SPE was never (yet) interrupted about the request
  // at all, and in the last the operation has already completed, so there is
  // nothing left to abort. Deasserts the same cycle SPE posts DONE/ERROR.
  output logic        ns2s_abort_irq_o,

  // One-cycle pulse: the hardware's own record that NS has consumed/read the
  // posted response (i.e. resp_ack_set_i was accepted in ST_RESP_READY).
  // This is what actually causes ready_o to go back to 1 the following cycle
  // (via the ST_RESP_READY -> ST_IDLE transition below) - it is NOT a second
  // way for software to set READY. Software's only lever here is writing
  // CSR_NS.RESP_ACK, which is already qualified (state == ST_RESP_READY) by
  // the caller before it ever reaches resp_ack_set_i; this pulse is exposed
  // purely for observability (audit trail, driving an external timeout
  // clear, etc.) by whoever integrates this block.
  output logic        resp_read_done_o
);

  mbox_state_e state_q, state_d;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) state_q <= ST_IDLE;
    else         state_q <= state_d;
  end

  always_comb begin
    state_d       = state_q;
    auto_err_wr_o = 1'b0;
    clear_resp_o  = 1'b0;

    unique case (state_q)
      ST_IDLE: begin
        if (req_valid_set_i) state_d = ST_SANITIZE;
      end

      ST_SANITIZE: begin
        // PARAM/TX/RX registers are stable here: they can only be written by
        // NS while READY, and READY drops the same cycle VALID is accepted,
        // so no further writes are possible until the FSM returns to IDLE.
        state_d = mbox_state_e'(sanitize_ok_i ? ST_REQ_PENDING : ST_AUTO_ERROR);
      end

      ST_AUTO_ERROR: begin
        // Sanitizer rejected the request: the SPE is never interrupted and
        // never sees the bad pointers. The FSM posts the error response
        // itself, exactly as if the SPE had done so.
        auto_err_wr_o = 1'b1;
        state_d       = ST_RESP_READY;
      end

      ST_REQ_PENDING: begin
        if (s_done_set_i || s_error_set_i) state_d = ST_RESP_READY;
        // ABORT is advisory only: the FSM cannot forcibly stop work the SPE
        // may already have started. abort_latched_o is exposed so the SPE
        // can observe it (e.g. via CSR_NS) and decide to bail out with
        // ERROR/RV_ERR_ABORTED on its own.
      end

      ST_RESP_READY: begin
        if (resp_ack_set_i) begin
          clear_resp_o = 1'b1;
          state_d      = ST_IDLE;
        end
      end

      default: state_d = ST_IDLE;
    endcase
  end

  // Abort request latch: sticky for the duration of one transaction, cleared
  // whenever the mailbox is idle.
  logic abort_q;
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni)                    abort_q <= 1'b0;
    else if (clear_resp_o || (state_q == ST_IDLE)) abort_q <= 1'b0;
    else if (req_abort_set_i)       abort_q <= 1'b1;
  end
  assign abort_latched_o = abort_q;

  // Gated to ST_REQ_PENDING specifically (not "busy"/"not IDLE") so this can
  // only ever assert once the SPE has actually been notified of the request
  // it would apply to, and so it self-resolves the same-cycle
  // ABORT-vs-DONE race in NS's favor never winning: state_q and abort_q both
  // update on the same edge a same-cycle DONE arrives, so by the time
  // abort_q reads 1 the state has already left ST_REQ_PENDING and this gate
  // reads false. See README for the full analysis.
  assign ns2s_abort_irq_o = (state_q == ST_REQ_PENDING) && abort_q;

  assign state_o    = state_q;
  assign ready_o     = (state_q == ST_IDLE); // hardware-only, always - see header comment
  assign ns2s_irq_o  = (state_q == ST_REQ_PENDING);
  assign s2ns_irq_o  = (state_q == ST_RESP_READY);

  // Pulses for exactly the cycle NS's RESP_ACK write is accepted in
  // ST_RESP_READY - i.e. the same cycle clear_resp_o fires and state_d moves
  // to ST_IDLE, so ready_o reads 1 starting the very next cycle.
  assign resp_read_done_o = (state_q == ST_RESP_READY) && resp_ack_set_i;

endmodule : mailbox_fsm
