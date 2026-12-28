

//-----------------------------------------------------------------------------
// File: plic_core.sv
// Multi-context PLIC core. Supports two contexts:
//   c=0  M-mode (hart 0, M)
//   c=1  S-mode (hart 0, S)
// Per-context register layout (RISC-V PLIC spec):
//   Enable    @ 0x002000 + c*0x80   (word addr 0x000800 + c*0x20)
//   Threshold @ 0x200000 + c*0x1000 (word addr 0x080000 + c*0x400)
//   Claim/Cmp @ 0x200004 + c*0x1000 (word addr 0x080001 + c*0x400)
//-----------------------------------------------------------------------------
module plic_core #(
  parameter int NUM_SOURCES_P  = plic_pkg::NUM_SOURCES,
  parameter int NUM_CONTEXTS_P = plic_pkg::NUM_CONTEXTS
)(
  input  logic                          clk,
  input  logic                          rst_n,

  // Wishbone-lite slave interface
  input  logic [23:0]                   wb_addr_i,
  input  logic [31:0]                   wb_wdata_i,
  input  logic                          wb_write_i,
  input  logic                          wb_read_i,
  input  logic [3:0]                    wb_sel_i,
  output logic [31:0]                   wb_rdata_o,

  // Pending bits from gateways
  input  logic [NUM_SOURCES_P:1]        gateway_pending,

  // Completion ID back to gateways (any context's complete write)
  output logic [plic_pkg::SOURCE_ID_WIDTH-1:0] complete_id_o,

  // Per-context interrupt request to the core (irq_o[0]=MEIP, irq_o[1]=SEIP)
  output logic [NUM_CONTEXTS_P-1:0]     irq_o
);
  import plic_pkg::*;

  // Hardcoded address constants per context (NUM_CONTEXTS_P expected = 2)
  localparam logic [21:0] EN_ADDR_M  = 22'h000800;
  localparam logic [21:0] EN_ADDR_S  = 22'h000820;
  localparam logic [21:0] THR_ADDR_M = 22'h080000;
  localparam logic [21:0] THR_ADDR_S = 22'h080400;
  localparam logic [21:0] CLM_ADDR_M = 22'h080001;
  localparam logic [21:0] CLM_ADDR_S = 22'h080401;

  // Per-context state
  logic [PRIORITY_WIDTH-1:0]  max_priority [NUM_CONTEXTS_P];
  logic [SOURCE_ID_WIDTH-1:0] max_id       [NUM_CONTEXTS_P];
  logic [SOURCE_ID_WIDTH-1:0] claim_id     [NUM_CONTEXTS_P];
  logic                       claim_sig    [NUM_CONTEXTS_P];
  logic                       complete_sig [NUM_CONTEXTS_P];

  // =================================================================== //
  //                           Priority registers                        //
  // =================================================================== //
  logic [PRIORITY_WIDTH-1:0] priority_o [1:NUM_SOURCES_P];

  always_ff @(posedge clk, negedge rst_n) begin
      if(~rst_n) begin
          for(int i = 1; i <= NUM_SOURCES_P ; i=i+1)
              priority_o[i] <= 'b0;
      end else if (wb_write_i & wb_addr_i[23:7] == 'b0) begin
          // Words 1..31 with a 5-bit index (was words 0..7, [4:2]: source 8 and up could not
          // be given a priority, so their interrupts never fired). Out-of-range words ignored.
          if (wb_sel_i[0] && wb_addr_i[6:2] != 5'd0 && 32'(wb_addr_i[6:2]) <= NUM_SOURCES_P)
              priority_o[wb_addr_i[6:2]][PRIORITY_WIDTH-1:0  ] <= wb_wdata_i[PRIORITY_WIDTH-1:0 ];
      end
  end

  // =================================================================== //
  //                  Per-context Enable Registers                       //
  // =================================================================== //
  logic [NUM_SOURCES_P:0] en_reg [NUM_CONTEXTS_P];

  always_ff @(posedge clk, negedge rst_n) begin
      if(~rst_n) begin
          for (int c = 0; c < NUM_CONTEXTS_P; c++) en_reg[c] <= 'b0;
      end else begin
          for (int c = 0; c < NUM_CONTEXTS_P; c++) en_reg[c][0] <= 1'b0;
          if (wb_write_i & wb_sel_i[0]) begin
              if (wb_addr_i[23:2] == EN_ADDR_M)
                  en_reg[0][NUM_SOURCES_P:1] <= wb_wdata_i[NUM_SOURCES_P:1];
              else if (wb_addr_i[23:2] == EN_ADDR_S)
                  en_reg[1][NUM_SOURCES_P:1] <= wb_wdata_i[NUM_SOURCES_P:1];
          end
      end
  end

  // =================================================================== //
  //                    Interrupt Pending Registers                      //
  //  Cleared when ANY context performs a claim for that source          //
  // =================================================================== //
  logic [NUM_SOURCES_P:0] ip_reg;

  always_ff @(posedge clk, negedge rst_n) begin
      if(~rst_n) begin
          ip_reg[0] <= 1'b0;
          for(int i = 1; i <= NUM_SOURCES_P ; i=i+1)
              ip_reg[i] <= 'b0;
      end else begin
          ip_reg[0] <= 1'b0;
          for(int i = 1; i <= NUM_SOURCES_P ; i=i+1) begin
             logic any_claim;
             any_claim = 1'b0;
             for (int c = 0; c < NUM_CONTEXTS_P; c++)
                 any_claim = any_claim | (claim_sig[c] & (claim_id[c] == SOURCE_ID_WIDTH'(i)));  // BL-04
             if(gateway_pending[i])
                  ip_reg[i] <= 1'b1;
              else if (any_claim)
                  ip_reg[i] <= 1'b0;
          end
      end
  end

  // =================================================================== //
  //                  Per-context Threshold Registers                    //
  // =================================================================== //
  logic [THRESHOLD_WIDTH-1:0] thr_reg [NUM_CONTEXTS_P];

  always_ff @(posedge clk, negedge rst_n) begin
      if(~rst_n) begin
          for (int c = 0; c < NUM_CONTEXTS_P; c++) thr_reg[c] <= 'b0;
      end else if (wb_write_i) begin
          if (wb_addr_i[23:2] == THR_ADDR_M) begin
              if (wb_sel_i[0]) thr_reg[0][7 : 0] <= wb_wdata_i[7 : 0];
              if (wb_sel_i[1]) thr_reg[0][15: 8] <= wb_wdata_i[15: 8];
              if (wb_sel_i[2]) thr_reg[0][23:16] <= wb_wdata_i[23:16];
              if (wb_sel_i[3]) thr_reg[0][31:24] <= wb_wdata_i[31:24];
          end else if (wb_addr_i[23:2] == THR_ADDR_S) begin
              if (wb_sel_i[0]) thr_reg[1][7 : 0] <= wb_wdata_i[7 : 0];
              if (wb_sel_i[1]) thr_reg[1][15: 8] <= wb_wdata_i[15: 8];
              if (wb_sel_i[2]) thr_reg[1][23:16] <= wb_wdata_i[23:16];
              if (wb_sel_i[3]) thr_reg[1][31:24] <= wb_wdata_i[31:24];
          end
      end
  end

  // =================================================================== //
  //              Per-context Claim/Complete signal generation            //
  // =================================================================== //
  always_comb begin
      for (int c = 0; c < NUM_CONTEXTS_P; c++) begin
          claim_sig[c]    = 1'b0;
          complete_sig[c] = 1'b0;
      end
      if (wb_read_i & (wb_addr_i[23:2] == CLM_ADDR_M))       claim_sig[0]    = 1'b1;
      else if (wb_write_i & (wb_addr_i[23:2] == CLM_ADDR_M)) complete_sig[0] = 1'b1;
      if (wb_read_i & (wb_addr_i[23:2] == CLM_ADDR_S))       claim_sig[1]    = 1'b1;
      else if (wb_write_i & (wb_addr_i[23:2] == CLM_ADDR_S)) complete_sig[1] = 1'b1;
  end

  // =================================================================== //
  //                Per-context Priority arbitration & IRQ                //
  // =================================================================== //
  genvar c, j;
  generate
    for (c = 0; c < NUM_CONTEXTS_P; c++) begin: g_ctx_arb
      logic [PRIORITY_WIDTH-1:0]  ctx_priority     [NUM_SOURCES_P:0];
      logic [SOURCE_ID_WIDTH-1:0] ctx_id           [NUM_SOURCES_P:0];
      logic [PRIORITY_WIDTH-1:0]  ctx_comparator_i [NUM_SOURCES_P:0];
      logic                       ctx_comparator_o [NUM_SOURCES_P:0];
      logic [PRIORITY_WIDTH-1:0]  ctx_and_o        [NUM_SOURCES_P:0];

      assign ctx_priority[0] = 'b0;
      assign ctx_id[0]       = 'b0;

      for(j = 1; j <= NUM_SOURCES_P; j = j+1) begin : sel_loop
         assign ctx_and_o[j]        =  {PRIORITY_WIDTH{ip_reg[j]}}    &  priority_o[j];
         assign ctx_comparator_i[j] =  {PRIORITY_WIDTH{en_reg[c][j]}} &  ctx_and_o[j];
         assign ctx_comparator_o[j] =  (ctx_comparator_i[j] > ctx_priority[j-1]);
         assign ctx_priority[j]     =  ctx_comparator_o[j] ? ctx_and_o[j]              : ctx_priority[j-1];
         assign ctx_id[j]           =  ctx_comparator_o[j] ? j[SOURCE_ID_WIDTH-1:0]    : ctx_id[j-1];
      end

      assign max_priority[c] = ctx_priority[NUM_SOURCES_P];
      assign max_id[c]       = ctx_id[NUM_SOURCES_P];
      assign claim_id[c]     = max_id[c];

      assign irq_o[c] = ({{(THRESHOLD_WIDTH - PRIORITY_WIDTH){1'b0}}, max_priority[c]} > thr_reg[c]);
    end
  endgenerate

  // complete_id back to gateways: whichever context wrote (only one per cycle)
  logic any_complete;
  always_comb begin
      any_complete = 1'b0;
      for (int c2 = 0; c2 < NUM_CONTEXTS_P; c2++)
          any_complete = any_complete | complete_sig[c2];
  end
  assign complete_id_o = any_complete ? wb_wdata_i[SOURCE_ID_WIDTH-1:0] : '0;

  // =================================================================== //
  //                              Read logic                              //
  // =================================================================== //
  always_comb begin
      wb_rdata_o = 32'd0;
      if (wb_read_i) begin
          // AUDIT-FIX PLIC-B5 (cvw plic_apb.sv:150 consistent read/write decode):
          // tighten the priority READ decode to match the WRITE decode (words 0..7,
          // wb_addr_i[23:5]=='b0). The old `< 32` guard admitted words 8..31 and
          // aliased them back via the 3-bit index wb_addr_i[4:2]; word 0 also indexed
          // the non-existent priority_o[0]. Now only the real priority words decode,
          // and word 0 (reserved, no source 0) reads 0.
          if (wb_addr_i[23:7] == 'b0) begin
              if (wb_addr_i[6:2] == 5'd0 || 32'(wb_addr_i[6:2]) > NUM_SOURCES_P)
                  wb_rdata_o = 32'd0;                  // word 0 reserved; no such source
              else
                  wb_rdata_o = {{(32-PRIORITY_WIDTH){1'b0}}, priority_o[wb_addr_i[6:2]]};
          end
          // Pending bits @ 0x1000 (shared across contexts)
          else if (wb_addr_i[23:2] == 22'h00400) begin
              wb_rdata_o = {{(31-NUM_SOURCES_P){1'b0}}, ip_reg};   // ip_reg[0] = source 0 (BL-04)
          end
          // Per-context Enable / Threshold / Claim
          else if (wb_addr_i[23:2] == EN_ADDR_M)  wb_rdata_o = {{(31-NUM_SOURCES_P){1'b0}}, en_reg[0]};
          else if (wb_addr_i[23:2] == EN_ADDR_S)  wb_rdata_o = {{(31-NUM_SOURCES_P){1'b0}}, en_reg[1]};
          else if (wb_addr_i[23:2] == THR_ADDR_M) wb_rdata_o = thr_reg[0];
          else if (wb_addr_i[23:2] == THR_ADDR_S) wb_rdata_o = thr_reg[1];
          else if (wb_addr_i[23:2] == CLM_ADDR_M) wb_rdata_o = {{(32-SOURCE_ID_WIDTH){1'b0}}, claim_id[0]};
          else if (wb_addr_i[23:2] == CLM_ADDR_S) wb_rdata_o = {{(32-SOURCE_ID_WIDTH){1'b0}}, claim_id[1]};
      end
  end

endmodule
