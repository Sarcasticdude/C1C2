///////////////////////////////////////////
// cvw_ahb_to_memout.sv
//
// Concordia-2 glue (2026-07-28), NOT part of upstream CVW.
//
// Purpose: AHB-Lite slave that terminates the CVW `ahbcacheinterface` AHB manager
//          and converts its INCR4 x 64-bit line bursts (AHBW=64, BEATSPERLINE=4 =>
//          256-bit line) into our whole-line mem_out_* handshake (the same 256-bit
//          outport contract l2_cache exposes and l2_cache_outport consumes).
//
//   Read  burst : latch line addr, pulse mem_out_rd_o (wait accept then ack), take
//                 mem_out_read_data_i[255:0], stream it back as 4 x HRDATA[63:0]
//                 beats (HREADY sequences the beats; wait-stated while fetching).
//   Write burst : collect the 4 x HWDATA[63:0] beats into mem_out_write_data_o
//                 [255:0], then pulse mem_out_wr_o (wait accept then ack).
//
// The mem_out_* side follows the ultraembedded-style request/ack contract used by
// l2_cache_outport: assert rd_o/wr_o until accept_i captures the request, then wait
// ack_i (read data valid with ack). Beat-level AHB timing is validated by the
// 70/70 + VM gate; this file is the structural converter.
//
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
////////////////////////////////////////////////////////////////////////////////////////////////

module cvw_ahb_to_memout #(
  parameter int AHBW         = 64,
  parameter int PA_BITS      = 32,
  parameter int LINELEN      = 256,
  parameter int BEATSPERLINE = 4
)(
  input  logic                 HCLK,
  input  logic                 HRESETn,

  // ---- AHB-Lite slave (CVW ahbcacheinterface is the manager) ----
  input  logic [1:0]           HTRANS,
  input  logic                 HWRITE,
  input  logic [2:0]           HSIZE,
  input  logic [2:0]           HBURST,
  input  logic [PA_BITS-1:0]   HADDR,
  input  logic [AHBW-1:0]      HWDATA,
  input  logic [AHBW/8-1:0]    HWSTRB,
  output logic                 HREADY,
  output logic [AHBW-1:0]      HRDATA,

  // ---- whole-line mem_out handshake (l2_cache-compatible) ----
  output logic                 mem_out_wr_o,
  output logic                 mem_out_rd_o,
  output logic [31:0]          mem_out_addr_o,
  output logic [LINELEN-1:0]   mem_out_write_data_o,
  input  logic                 mem_out_accept_i,
  input  logic                 mem_out_ack_i,
  input  logic                 mem_out_error_i,
  input  logic [LINELEN-1:0]   mem_out_read_data_i
);

  localparam logic [1:0] HTRANS_NONSEQ = 2'b10;      // start of a burst
  localparam int         LINEBYTES     = LINELEN/8;   // 32
  localparam int         OFFBITS       = $clog2(LINEBYTES);                     // 5
  localparam int         BEATBITS      = (BEATSPERLINE > 1) ? $clog2(BEATSPERLINE) : 1;

  typedef enum logic [2:0] {S_IDLE, S_RD_FETCH, S_RD_BEAT, S_WR_COLLECT, S_WR_STORE} state_t;
  state_t             state_q, state_n;

  logic [PA_BITS-1:0] addr_q,  addr_n;
  logic [LINELEN-1:0] rdata_q, rdata_n;
  logic [LINELEN-1:0] wdata_q, wdata_n;
  logic [BEATBITS-1:0] beat_q, beat_n;
  logic               acc_q,   acc_n;   // mem_out request captured (accept seen)
  // Pended refill fetch that overlaps a dirty-eviction writeback (AHB address-phase
  // pipelining): the CVW bus manager issues the WRITEBACK then the REFILL FETCH of the
  // same line back-to-back; the fetch's NONSEQ address phase is presented DURING the
  // writeback's data phase (while this slave is in S_WR_COLLECT), i.e. before the
  // writeback's mem_out store finishes. Latch it here so it isn't lost.
  logic               pend_v,  pend_n;
  logic [PA_BITS-1:0] pend_addr_q, pend_addr_nx;

  wire                addr_ph_req = (HTRANS == HTRANS_NONSEQ);
  wire [PA_BITS-1:0]  line_addr   = {HADDR[PA_BITS-1:OFFBITS], {OFFBITS{1'b0}}};

  always_comb begin
    // defaults
    state_n              = state_q;
    addr_n               = addr_q;
    rdata_n              = rdata_q;
    wdata_n              = wdata_q;
    beat_n               = beat_q;
    acc_n                = acc_q;
    pend_n               = pend_v;
    pend_addr_nx         = pend_addr_q;

    HREADY               = 1'b1;
    HRDATA               = rdata_q[AHBW-1:0];
    mem_out_rd_o         = 1'b0;
    mem_out_wr_o         = 1'b0;
    mem_out_addr_o       = {{(32-PA_BITS){1'b0}}, addr_q};
    mem_out_write_data_o = wdata_q;

    case (state_q)
      // ---- accept the start of a burst ----
      S_IDLE: begin
        HREADY = 1'b1;
        beat_n = '0;
        acc_n  = 1'b0;
        if (addr_ph_req) begin
          addr_n = line_addr;
          state_n = HWRITE ? S_WR_COLLECT : S_RD_FETCH;
        end
      end

      // ---- READ: fetch the whole 256-bit line from memory ----
      S_RD_FETCH: begin
        HREADY         = 1'b0;               // wait-state the AHB data phase
        mem_out_rd_o   = ~acc_q;             // pulse request until captured
        mem_out_addr_o = {{(32-PA_BITS){1'b0}}, addr_q};
        if (mem_out_rd_o & mem_out_accept_i) acc_n = 1'b1;
        if (mem_out_ack_i) begin
          rdata_n = mem_out_read_data_i;
          beat_n  = '0;
          acc_n   = 1'b0;
          state_n = S_RD_BEAT;
        end
      end

      // ---- READ: stream the 4 x 64-bit beats back to the manager ----
      S_RD_BEAT: begin
        HREADY = 1'b1;
        HRDATA = rdata_q[beat_q*AHBW +: AHBW];
        beat_n = beat_q + 1'b1;
        if (beat_q == BEATBITS'(BEATSPERLINE-1)) state_n = S_IDLE;
      end

      // ---- WRITE: collect the 4 x 64-bit data beats from the manager ----
      S_WR_COLLECT: begin
        HREADY = 1'b1;
        wdata_n[beat_q*AHBW +: AHBW] = HWDATA;
        beat_n = beat_q + 1'b1;
        // The refill FETCH's NONSEQ address phase overlaps the last writeback data
        // beat(s). The writeback's own beats are SEQ, so any NONSEQ here is the
        // following read fetch (HWRITE low) — capture it so it is not dropped.
        if (addr_ph_req & ~HWRITE) begin
          pend_n       = 1'b1;
          pend_addr_nx = line_addr;
        end
        if (beat_q == BEATBITS'(BEATSPERLINE-1)) begin
          beat_n  = '0;
          acc_n   = 1'b0;
          state_n = S_WR_STORE;
        end
      end

      // ---- WRITE: push the whole 256-bit line to memory ----
      S_WR_STORE: begin
        HREADY         = 1'b0;
        mem_out_wr_o   = ~acc_q;
        mem_out_addr_o = {{(32-PA_BITS){1'b0}}, addr_q};
        if (mem_out_wr_o & mem_out_accept_i) acc_n = 1'b1;
        // Also latch the fetch if its NONSEQ arrives while the store is in flight
        // (HREADY low here holds the manager's address phase, so it is stable).
        if (addr_ph_req & ~HWRITE) begin
          pend_n       = 1'b1;
          pend_addr_nx = line_addr;
        end
        if (mem_out_ack_i) begin
          acc_n   = 1'b0;
          if (pend_n) begin        // writeback done -> service the pended refill fetch
            addr_n  = pend_addr_nx;
            beat_n  = '0;
            pend_n  = 1'b0;
            state_n = S_RD_FETCH;
          end else begin
            state_n = S_IDLE;
          end
        end
      end

      default: state_n = S_IDLE;
    endcase
  end

  always_ff @(posedge HCLK) begin
    if (~HRESETn) begin
      state_q     <= S_IDLE;
      addr_q      <= '0;
      rdata_q     <= '0;
      wdata_q     <= '0;
      beat_q      <= '0;
      acc_q       <= 1'b0;
      pend_v      <= 1'b0;
      pend_addr_q <= '0;
    end else begin
      state_q     <= state_n;
      addr_q      <= addr_n;
      rdata_q     <= rdata_n;
      wdata_q     <= wdata_n;
      beat_q      <= beat_n;
      acc_q       <= acc_n;
      pend_v      <= pend_n;
      pend_addr_q <= pend_addr_nx;
    end
  end

  // Unused AHB control/decoration + error input (single-slave, fixed size line).
  wire _unused = &{1'b0, HSIZE, HBURST, HWSTRB, mem_out_error_i};

endmodule
