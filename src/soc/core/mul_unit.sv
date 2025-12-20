////////////////////////////////////////////////////////////////////////////
//
// - Five Stage pipeplined multiplier using 3 <XLEN/2> bit multipliers.
// - Uses 2 cycles in case of mulw.
// - Implemented using Karatsuba Algorithm:
//  // Z0 = a_lo * b_lo;
//  // Z1 = alo_ahi * bhi_blo;
//  // Z2 = a_hi * b_hi;
//  // alo_ahi = a_lo - a_hi;
//  // bhi_blo = b_hi - b_lo;
//  // Z1 = (a_lo - a_hi) * (b_hi - b_lo);
//  // a * b = [Z2 << 2*WIDTH] + [(Z1 + Z2 + Z0) << WIDTH] + Z0;
//
// Five stages are named as: input(_i), _ff, _ff1, _ff2, output(_ff3 or _o)
//
/////////////////////////////////////////////////////////////////////////////

module mul_unit #(parameter XLEN = 64,
                  parameter ROB_DEPTH = 64)(
    input  logic             clk,
    input logic              valid_i,
    input logic              is_word_i,
    input  logic             reset_n,
    input  logic             stall_i,
    input  logic [2:0]       funct3_i,    // 000: MUL, 001: MULH, 010: MULHSU, 011: MULHU
    input  logic [4:0]       rd_i,
    input  logic [$clog2(ROB_DEPTH)-1:0] rob_id_i,
    input  logic [XLEN-1:0]  rs1_i,
    input  logic [XLEN-1:0]  rs2_i,
    output logic [4:0]       rd_ff,  // ff stage
    output logic [4:0]       rd_ff1, // ff1 stage
    output logic [4:0]       rd_ff2, // ff2 stage
    output logic [4:0]       rd_o,   // rd of retiring inst
    output logic [$clog2(ROB_DEPTH)-1:0] rob_id_o,   // rob_id of retiring inst
    output logic [XLEN-1:0]  result_o,
    output logic busy_o,
    output logic valid_o
);


  localparam HALF = XLEN / 2;

  logic [4:0]       rd_ff3; // ff3 stage rd -- different from rd_o

// 32 bit wide
  logic [HALF-1:0] a_lo, b_lo;
  logic [HALF-1:0] a_hi, b_hi;

// 33 bit wide
  logic signed [HALF:0] a_lo_ext, b_lo_ext;
  logic signed [HALF:0] a_hi_ext, b_hi_ext;

// 66 bit wide
  logic signed [XLEN+1:0] z0_ff, z2_ff, z0_ff1, z2_ff1, z0_ff2, z2_ff2, z0_ff3;

// 68 bit wide
  logic signed [XLEN+3:0] z1_ff1, z1_ff2;

  logic a_sign, b_sign;

  logic [HALF+1:0] alo_ahi_ext_ff, bhi_blo_ext_ff;
  logic [XLEN+2:0] z2_p_z0_ff1;
  logic [XLEN+2:0] z2_p_z0_ff2;
  logic [XLEN+4:0] middle_ff2;

  logic skip_pipeline;
  logic valid_ff, valid_ff1, valid_ff2, valid_ff3;
  logic is_word_ff, is_word_ff1, is_word_ff2, is_word_ff3;
  logic [2:0] funct3_ff, funct3_ff1, funct3_ff2, funct3_ff3;
  logic signed [2*XLEN+1:0] final_product_ff2;              // 130 bits
  logic signed [2*XLEN+1:0] final_product_ff3;              // 130 bits
  logic signed [2*XLEN-1:0] final_product;                  // 128 bits
  logic [2:0] final_funct3;

  logic [$clog2(ROB_DEPTH)-1:0] rob_id_ff;  // ff stage
  logic [$clog2(ROB_DEPTH)-1:0] rob_id_ff1; // ff1 stage
  logic [$clog2(ROB_DEPTH)-1:0] rob_id_ff2; // ff2 stage
  logic [$clog2(ROB_DEPTH)-1:0] rob_id_ff3; // ff3 stage

  // Determine which stage is retiring in the CURRENT cycle
  logic retiring_ff3, retiring_ff2, retiring_ff1, retiring_ff;
  
  assign a_lo   = rs1_i[HALF-1:0   ];
  assign a_hi   = rs1_i[XLEN-1:HALF];
  assign b_lo   = rs2_i[HALF-1:0   ];
  assign b_hi   = rs2_i[XLEN-1:HALF];
  assign a_sign = rs1_i[XLEN-1];
  assign b_sign = rs2_i[XLEN-1];

  // busy : cannot take input due to full pipeline and stall
  assign busy_o = stall_i & valid_ff & valid_ff1 & valid_ff2 & valid_ff3;

  // Stage 0-2: compute a_lo - a_hi and b_lo - b_hi (extended)
  always_ff @ (posedge clk or negedge reset_n) begin
    if (~reset_n) begin
      funct3_ff   <= 3'b000;
      rd_ff       <= 'b0;
      rob_id_ff   <= 'b0;
      valid_ff    <= 'b0;
      is_word_ff  <= 1'b0;

      alo_ahi_ext_ff <= 'b0;
      bhi_blo_ext_ff <= 'b0;
    end
    else if (~busy_o) begin
      funct3_ff   <= funct3_i;
      rd_ff       <= rd_i;
      rob_id_ff   <= rob_id_i;
      valid_ff    <= valid_i; 
      is_word_ff  <= is_word_i;

      alo_ahi_ext_ff <= a_lo_ext - a_hi_ext;
      bhi_blo_ext_ff <= b_hi_ext - b_lo_ext;
    end
  end

  always_comb begin
    a_lo_ext = {1'b0  , a_lo};
    b_lo_ext = {1'b0  , b_lo};
    a_hi_ext = {1'b0  , a_hi};
    b_hi_ext = {1'b0  , b_hi};
    unique case (funct3_i)
      3'b000, 3'b001: begin // signed × signed
        a_hi_ext = {a_sign, a_hi};
        b_hi_ext = {b_sign, b_hi};
      end
      3'b010: begin // signed × unsigned
        a_hi_ext = {a_sign, a_hi};
        b_hi_ext = {1'b0  , b_hi};
      end
      3'b011: begin // unsigned × unsigned
        a_hi_ext = {1'b0  , a_hi};
        b_hi_ext = {1'b0  , b_hi};
      end
      default: begin
        a_hi_ext = {1'b0  , a_hi};
        b_hi_ext = {1'b0  , b_hi};
      end
    endcase
  end

  // these two multipliers sit in both input and ff stage
  mul_full_result #(HALF) mul_inst_z0 ( 
    .rs1_sign_i(a_lo_ext[HALF]), .rs1_i(a_lo_ext[HALF-1:0]),
    .rs2_sign_i(b_lo_ext[HALF]), .rs2_i(b_lo_ext[HALF-1:0]),
    .result_o(z0_ff), .*
  );
  mul_full_result #(HALF) mul_inst_z2 ( 
    .rs1_sign_i(a_hi_ext[HALF]), .rs1_i(a_hi_ext[HALF-1:0]),
    .rs2_sign_i(b_hi_ext[HALF]), .rs2_i(b_hi_ext[HALF-1:0]),
    .result_o(z2_ff), .*
  );

  // input stage ends -- output are above
  always_ff @ (posedge clk or negedge reset_n)begin
    if(~reset_n) begin
      funct3_ff1  <= 3'b000;
      rd_ff1      <= 'b0;
      rob_id_ff1  <= 'b0;
      valid_ff1   <= 'b0;
      is_word_ff1 <= 1'b0;

      z0_ff1 <= 'b0;
      z2_ff1 <= 'b0;
    end
    else if(~(stall_i & valid_ff1 & valid_ff2 & valid_ff3)) begin
      funct3_ff1  <= funct3_ff;
      rd_ff1      <= rd_ff;
      rob_id_ff1  <= rob_id_ff;
      valid_ff1   <= (retiring_ff && ~stall_i) ? 1'b0 : valid_ff; // if retiring in ff, stop valid propagation
      is_word_ff1 <= is_word_ff;

      z0_ff1 <= z0_ff;
      z2_ff1 <= z2_ff;
    end
  end
  assign z2_p_z0_ff1 = z0_ff1 + z2_ff1;

  mul_full_result #(HALF+2) mul_inst_z1 (  // this multipliers sits in both ff and ff1 stages
    .rs1_sign_i(alo_ahi_ext_ff[HALF+1]), .rs1_i(alo_ahi_ext_ff[HALF+1:0]), // Pass full 34 bits [33:0]
    .rs2_sign_i(bhi_blo_ext_ff[HALF+1]), .rs2_i(bhi_blo_ext_ff[HALF+1:0]), // Pass full 34 bits [33:0]
    .result_o(z1_ff1), .*
  );
  // Stage 3: register partials and add - ff1_stage
  always_ff @ (posedge clk or negedge reset_n) begin
    if(~reset_n) begin
      funct3_ff2  <= 3'b000;
      rd_ff2      <= 'b0;
      rob_id_ff2  <= 'b0;
      valid_ff2   <= 'b0;
      is_word_ff2 <= 1'b0;

      z2_p_z0_ff2 <= 'b0;
      z0_ff2      <= 'b0;
      z1_ff2      <= 'b0;
      z2_ff2      <= 'b0;
    end
    else if(~(stall_i & valid_ff2 & valid_ff3)) begin
      funct3_ff2  <= funct3_ff1;
      rd_ff2      <= rd_ff1;
      rob_id_ff2  <= rob_id_ff1;
      valid_ff2   <= (retiring_ff1 && ~stall_i) ? 1'b0 : valid_ff1;
      is_word_ff2 <= is_word_ff1;

      z2_p_z0_ff2 <= z2_p_z0_ff1;
      z0_ff2      <= z0_ff1;
      z1_ff2      <= z1_ff1;
      z2_ff2      <= z2_ff1;
    end
  end

  assign middle_ff2 = z2_p_z0_ff2 + z1_ff2;
  
  // assemble product
  // Calculated Sign Extension
  // Total Width needed = 2*XLEN + 2 (130 bits)
  // Middle Term Shifted = (middle_ff2 << HALF)
  // We need to sign extend middle_ff2 to the full 130-bit width BEFORE shifting or adding.
  assign final_product_ff2 = 
  // Z0 (extended to 130 bits)
  {{(XLEN){z0_ff2[XLEN]}}, z0_ff2} 
  // Middle Term (Sign extended to 130 bits, then shifted)
  + ( { {(2*XLEN+2 - (XLEN+3)){middle_ff2[XLEN+2]}}, middle_ff2[XLEN+2:0] } << HALF )
  // Z2 (Shifted)
  + ( z2_ff2 << (2*HALF) );

                           
  // Stage 4: Output stage, not much happening (can be used for retiming)
  always_ff @ (posedge clk or negedge reset_n) begin
    if (~reset_n) begin
      funct3_ff3  <= 'b0;
      rd_ff3      <= 'b0;
      rob_id_ff3  <= 'b0;
      valid_ff3   <= 'b0; 
      is_word_ff3 <= 'b0;

      final_product_ff3 <= 'b0;
      z0_ff3 <= 'b0;
    end
    else if(~(stall_i & valid_ff3)) begin
      funct3_ff3  <= funct3_ff2 ;
      rd_ff3      <= rd_ff2;
      rob_id_ff3  <= rob_id_ff2;
      valid_ff3   <= (retiring_ff2 && ~stall_i) ? 1'b0 : valid_ff2;
      is_word_ff3 <= is_word_ff2;

      final_product_ff3 <= final_product_ff2;
      z0_ff3 <= z0_ff2;
    end
  end

  always_comb begin
    if (valid_ff3) begin
      final_product = is_word_ff3 ? {{(XLEN*2-31){z0_ff3[31]}}, z0_ff3[30:0]} : final_product_ff3[2*XLEN-1:0]; 
      final_funct3 = funct3_ff3;
    end else if (valid_ff2 & is_word_ff2) begin
      final_product = {{(XLEN*2-31){z0_ff2[31]}}, z0_ff2[30:0]};
      final_funct3 = funct3_ff2;
    end else if (valid_ff1 & is_word_ff1) begin 
      final_product = {{(XLEN*2-31){z0_ff1[31]}}, z0_ff1[30:0]};
      final_funct3 = funct3_ff1; 
    end else begin
      final_product = {{(XLEN*2-31){z0_ff[31]}}, z0_ff[30:0]};
      final_funct3 = funct3_ff;
    end
    result_o = (|final_funct3) ? final_product[2*XLEN-1:XLEN] : final_product[XLEN-1:0];
  end

  always_comb begin
  // Default: No one is retiring
    retiring_ff3 = 1'b0;
    retiring_ff2 = 1'b0;
    retiring_ff1 = 1'b0;
    retiring_ff  = 1'b0;
    rd_o         = 'b0;
    rob_id_o     = 'b0;
    
    // Priority Encoder
    if (valid_ff3) begin
      retiring_ff3 = 1'b1;         // Standard 64-bit completion
      rd_o         = rd_ff3;
      rob_id_o     = rob_id_ff3;
    end else if (valid_ff2 & is_word_ff2) begin
      retiring_ff2 = 1'b1;         // Early exit Word in Stage 
      rd_o = rd_ff2;
      rob_id_o = rob_id_ff2;
    end else if (valid_ff1 & is_word_ff1) begin
      retiring_ff1 = 1'b1;         // Early exit Word in Stage 1
      rd_o = rd_ff1;
      rob_id_o = rob_id_ff1;
    end else if (valid_ff & is_word_ff) begin
      retiring_ff  = 1'b1;         // Early exit Word in Stage 0
      rd_o = rd_ff;
      rob_id_o = rob_id_ff;
    end
    valid_o = retiring_ff3 | retiring_ff2 | retiring_ff1 | retiring_ff;
  end

endmodule