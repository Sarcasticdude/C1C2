// -----------------------------------------------------------------------------
// mailbox_pkg.sv
//
// Shared parameters, register offsets, bit definitions and FSM state encoding
// for the secure/non-secure mailbox.
// -----------------------------------------------------------------------------
package mailbox_pkg;

  // ---------------------------------------------------------------------
  // Register byte offsets within the mailbox MMIO window (word aligned,
  // addr[1:0] must be 2'b00).
  // ---------------------------------------------------------------------
  localparam logic [7:0] REG_CSR_NS      = 8'h00; // NS-owned control/status
  localparam logic [7:0] REG_CMD         = 8'h04; // NS-owned: requested command
  localparam logic [7:0] REG_PARAM_ADDR  = 8'h08; // NS-owned: ptr to a parameter block
                                                   // (e.g. key handle, IV/nonce, AAD) that
                                                   // NS has already written, in the clear,
                                                   // to NS RAM before submitting
  localparam logic [7:0] REG_PARAM_LEN   = 8'h0C; // NS-owned: parameter block len
  localparam logic [7:0] REG_TX_ADDR     = 8'h10; // NS-owned: ptr to the input buffer in
                                                   // NS RAM - the plaintext NS wants
                                                   // operated on. NS writes it there
                                                   // directly (normal bus write, not
                                                   // through this mailbox) before
                                                   // submitting the request
  localparam logic [7:0] REG_TX_LEN      = 8'h14; // NS-owned: input buffer len
  localparam logic [7:0] REG_RX_ADDR     = 8'h18; // NS-owned: ptr to the output buffer in
                                                   // NS RAM - where the SPE writes its
                                                   // result (e.g. ciphertext). The SPE
                                                   // writes it there directly over the
                                                   // shared bus once it has finished; this
                                                   // mailbox never sees or copies the
                                                   // payload bytes themselves, only the
                                                   // sanitized pointer/length
  localparam logic [7:0] REG_RX_LEN      = 8'h1C; // NS-owned: output buffer len
  localparam logic [7:0] REG_ARG0        = 8'h20; // SPE-owned: reserved arg
  localparam logic [7:0] REG_ARG1        = 8'h24; // SPE-owned: reserved arg
  localparam logic [7:0] REG_ARG2        = 8'h28; // SPE-owned: reserved arg
  // 0x2C reserved / not implemented
  localparam logic [7:0] REG_CSR_S       = 8'h30; // SPE-owned control/status
  localparam logic [7:0] REG_OUTPUT_LEN  = 8'h34; // SPE-owned: produced length
  localparam logic [7:0] REG_RV          = 8'h38; // SPE-owned: return value/status
  localparam logic [7:0] REG_VIOL_CNT    = 8'h3C; // RO: blocked illegal-write count

  // ---------------------------------------------------------------------
  // CSR_NS bit map (NSPE-owned control/status register)
  // ---------------------------------------------------------------------
  localparam int CSR_NS_VALID    = 0; // W: NS writes 1 to submit a request
                                       // R: reads back 1 while a request/response
                                       //    is outstanding (i.e. ~READY)
  localparam int CSR_NS_READY    = 1; // RO to NS: 1 = mailbox idle, can accept a request.
                                       // Deliberately hardware-only, unconditionally and
                                       // in every revision of this block: letting NS set
                                       // this directly would let a compromised NSPE fake
                                       // mailbox availability and desynchronize the FSM.
                                       // There is no bit anywhere in this register map
                                       // that lets software force READY high - the only
                                       // way READY becomes 1 after a response is for NS
                                       // to write RESP_ACK below, which hardware turns
                                       // into the ST_RESP_READY -> ST_IDLE transition.
  localparam int CSR_NS_ABORT    = 2; // W: NS writes 1 to request abort of a pending
                                       // request. R: reads back the latched abort flag.
  localparam int CSR_NS_RESP_ACK = 3; // W1P: this is the correct/only software-facing
                                       // way to signal "NS has read the response". NS
                                       // writes 1 (only legal while RESP_READY) to
                                       // acknowledge/consume the posted response; hardware
                                       // then clears all transaction registers and returns
                                       // the mailbox to IDLE, at which point READY reads
                                       // 1 again on its own. Also drives the FSM's
                                       // resp_read_done_o pulse (see mailbox_fsm.sv) for
                                       // observability. Always reads back 0.

  // ---------------------------------------------------------------------
  // CSR_S bit map (SPE-owned control/status register)
  // ---------------------------------------------------------------------
  localparam int CSR_S_DONE  = 0; // W: SPE writes 1 -> operation completed successfully
  localparam int CSR_S_ERROR = 1; // W: SPE writes 1 -> operation completed with error

  // ---------------------------------------------------------------------
  // RV (return value) codes
  // ---------------------------------------------------------------------
  // Must match software_stack/include/mailbox_abi.h (MBX_RV_*). Hardware
  // only ever writes RV_ERR_BAD_ARGS (auto-error); the rest are posted by the
  // SPE firmware and listed here so both sides share one numbering.
  localparam logic [31:0] RV_OK                 = 32'd0;
  localparam logic [31:0] RV_ERR_BAD_ARGS       = 32'd1;  // hardware sanitizer rejected
  localparam logic [31:0] RV_ERR_BAD_PARAM      = 32'd2;  // SPE: command/parameter block
  localparam logic [31:0] RV_ERR_BAD_ADDRESS    = 32'd3;  // SPE
  localparam logic [31:0] RV_ERR_BAD_KEY        = 32'd4;  // SPE
  localparam logic [31:0] RV_ERR_BAD_MECHANISM  = 32'd5;  // SPE
  localparam logic [31:0] RV_ERR_BUFFER_SMALL   = 32'd6;  // SPE (OUTPUT_LEN = required)
  localparam logic [31:0] RV_ERR_ABORTED        = 32'd7;  // SPE, after CSR_NS.ABORT
  localparam logic [31:0] RV_ERR_INTERNAL       = 32'd8;  // SPE
  localparam logic [31:0] RV_ERR_DATA_LEN       = 32'd9;  // SPE
  localparam logic [31:0] RV_ERR_ENC_DATA_LEN   = 32'd10; // SPE
  localparam logic [31:0] RV_ERR_ENC_DATA_INVAL = 32'd11; // SPE

  // ---------------------------------------------------------------------
  // Mailbox FSM states
  // ---------------------------------------------------------------------
  typedef enum logic [2:0] {
    ST_IDLE        = 3'd0, // waiting for a request, READY=1
    ST_SANITIZE    = 3'd1, // one-cycle address/length range check
    ST_REQ_PENDING = 3'd2, // NS2S asserted, waiting for SPE to post DONE/ERROR
    ST_AUTO_ERROR  = 3'd3, // sanitizer rejected request; FSM writes the response itself
    ST_RESP_READY  = 3'd4  // S2NS asserted, waiting for NSPE to acknowledge
  } mbox_state_e;

endpackage : mailbox_pkg
