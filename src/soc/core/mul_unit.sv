////////////////////////////////////////////////////////////////////////////
//
// - Five Stage pipeplined multiplier using 3 <XLEN/2> bit multipliers.
// - Uses 2 cycles in case of mulw.
// - Implemented using Karatsuba Algorithm:
//  // Z0 = a_lo * b_lo;
//  // Z1 = alo_ahi * blo_bhi;
//  // Z2 = a_hi * b_hi;
//  // alo_ahi = a_lo - a_hi;
//  // blo_bhi = b_lo - b_hi;
//  // Z1 = (a_lo - a_hi) * (b_lo - b_hi);
//  // a * b = [Z2 << 2*WIDTH] + [(Z1 + Z2 + Z0) << WIDTH] + Z0;
//
// Five stages are named as: input(_i), _ff, _ff1, _ff2, output(_ff3 or _o)
//
/////////////////////////////////////////////////////////////////////////////

module mul_unit #(parameter XLEN = 64,
                  parameter ROB_DEPTH = 64)(
    input  logic             clk,
    input logic              start_i,
    input logic              is_word_i,
    input  logic             reset_n,
    input  logic             stall_i,
    input  logic [2:0]       funct3_i,    // 000: MUL, 001: MULH, 010: MULHSU, 011: MULHU
    input  logic [4:0]       rd_i,
    input  logic [$clog2(ROB_DEPTH)-1:0] rob_id_i,
    input  logic [XLEN-1:0]  rs1_i,
    input  logic [XLEN-1:0]  rs2_i,
    output  logic [4:0]       rd_ff,  // ff stage
    output  logic [4:0]       rd_ff1, // ff1 stage
    output  logic [4:0]       rd_ff2, // ff2 stage
    output  logic [4:0]       rd_o,   // out stage
    output  logic [$clog2(ROB_DEPTH)-1:0] rob_id_o,   // out stage
    output logic [XLEN-1:0]  result_o,
    output logic             mul_busy_o,
    output logic             done_o
);

  localparam HALF = XLEN / 2;

// 32 bit wide
  logic [HALF-1:0] a_lo, b_lo;
  logic [HALF-1:0] a_hi, b_hi;

// 33 bit wide
  logic [HALF:0] a_lo_ext, b_lo_ext;
  logic [HALF:0] a_hi_ext, b_hi_ext;

// 66 bit wide
  logic signed [XLEN+1:0] z0_ff, z2_ff;
  logic signed [XLEN+1:0] z0_ff1, z1_ff1, z2_ff1;
  logic signed [XLEN+1:0] z0_ff2, z1_ff2, z2_ff2;

  logic a_sign, b_sign;

  logic [HALF:0] alo_ahi_ext_ff, blo_bhi_ext_ff;
  logic [XLEN+1:0] z2_p_z0_ff1;
  logic [XLEN+1:0] z2_p_z0_ff2;
  logic [XLEN+1:0] middle_ff2;

  logic skip_pipeline;
  logic mul_busy_ff, mul_busy_ff1, mul_busy_ff2;
  logic is_word_ff, is_word_ff1, is_word_ff2, is_word_ff3;
  logic [2:0] funct3_ff, funct3_ff1, funct3_ff2, funct3_ff3;
  logic signed [2*XLEN-1:0] final_product;                  // 128 bits
  logic signed [2*XLEN+1:0] final_product_ff2;              // 130 bits
  logic signed [2*XLEN+1:0] final_product_ff3;              // 130 bits

  logic [$clog2(ROB_DEPTH)-1:0] rob_id_ff;  // ff stage
  logic [$clog2(ROB_DEPTH)-1:0] rob_id_ff1; // ff1 stage
  logic [$clog2(ROB_DEPTH)-1:0] rob_id_ff2; // ff2 stage


  assign a_lo   = rs1_i[HALF-1:0   ];
  assign a_hi   = rs1_i[XLEN-1:HALF];
  assign b_lo   = rs2_i[HALF-1:0   ];
  assign b_hi   = rs2_i[XLEN-1:HALF];
  assign a_sign = rs1_i[XLEN-1];
  assign b_sign = rs2_i[XLEN-1];

// Stage 0-2: compute a_lo - a_hi and b_lo - b_hi (extended)
  always_ff @ (posedge clk or negedge reset_n) begin
    if (~reset_n) begin
      alo_ahi_ext_ff <= 'b0;
      blo_bhi_ext_ff <= 'b0;
    end
    else if (~stall_i) begin
      alo_ahi_ext_ff <= a_lo_ext - a_hi_ext;
      blo_bhi_ext_ff <= b_hi_ext - b_lo_ext;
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
      z0_ff1 <= 'b0;
      z2_ff1 <= 'b0;
    end
    else if(~stall_i) begin
      z0_ff1 <= z0_ff;
      z2_ff1 <= z2_ff;
    end
  end
  assign z2_p_z0_ff1 = z0_ff1 + z2_ff1;

  mul_full_result #(HALF) mul_inst_z1 (  // this multipliers sits in both ff and ff1 stages
    .rs1_sign_i(alo_ahi_ext_ff[HALF]), .rs1_i(alo_ahi_ext_ff[HALF-1:0]),
    .rs2_sign_i(blo_bhi_ext_ff[HALF]), .rs2_i(blo_bhi_ext_ff[HALF-1:0]),
    .result_o(z1_ff1), .*
  );

  // Stage 3: register partials and add - ff1_stage
  always_ff @ (posedge clk or negedge reset_n) begin
    if(~reset_n) begin
      z2_p_z0_ff2 <= 'b0;
      z0_ff2 <= 'b0;
      z1_ff2 <= 'b0;
      z2_ff2 <= 'b0;
    end
    else if(~stall_i) begin
      z2_p_z0_ff2 <= z2_p_z0_ff1;
      z0_ff2 <= z0_ff1;
      z1_ff2 <= z1_ff1;
      z2_ff2 <= z2_ff1;
    end
  end

  assign middle_ff2 = z2_p_z0_ff2 + z1_ff2;
  // assemble product
  assign final_product_ff2 = {{XLEN{z0_ff2[XLEN]}}, z0_ff2} 
                           + {{HALF{middle_ff2[XLEN-1]}}, middle_ff2[XLEN-1:0], {HALF{1'b0}}}
                           + (z2_ff2 << (2*HALF));

                           
  // Stage 4: Output stage, not much happening, to be used for retiming
  always_ff @ (posedge clk or negedge reset_n) begin
    if (~reset_n) begin
      final_product_ff3 <= 'b0;
    end
    else if(~stall_i) begin
      final_product_ff3 <= final_product_ff2;
    end
  end

  // pipelined control signals
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      funct3_ff <= 3'b000;
      funct3_ff1 <= 3'b000;
      funct3_ff2 <= 3'b000;
      funct3_ff3 <= 3'b000;

      rd_ff <= 'b0;
      rd_ff1 <= 'b0;
      rd_ff2 <= 'b0;
      rd_o <= 'b0;

      rob_id_ff <= 'b0;
      rob_id_ff1 <= 'b0;
      rob_id_ff2 <= 'b0;
      rob_id_o <= 'b0;

      mul_busy_ff <= 'b0;
      mul_busy_ff1 <= 'b0;
      mul_busy_ff2 <= 'b0;
      done_o <= 'b0;

      is_word_ff <= 1'b0;
      is_word_ff1 <= 1'b0;
      is_word_ff2 <= 1'b0;
      is_word_ff3 <= 1'b0;
    end else if (!stall_i) begin
      funct3_ff <= funct3_i;
      funct3_ff1 <= funct3_ff;
      funct3_ff2 <= funct3_ff1;
      funct3_ff3 <= skip_pipeline ? funct3_i : funct3_ff2 ;

      rd_ff <= rd_i;
      rd_ff1 <= rd_ff;
      rd_ff2 <= rd_ff1;
      rd_o <= rd_ff2;

      rob_id_ff <= rob_id_i;
      rob_id_ff1 <= rob_id_ff;
      rob_id_ff2 <= rob_id_ff1;
      rob_id_o <= rob_id_ff2;

      mul_busy_ff <= (skip_pipeline & start_i) ? 1'b0 : start_i; 
      mul_busy_ff1 <= mul_busy_ff;
      mul_busy_ff2 <= mul_busy_ff1;
      done_o <= mul_busy_ff2 | skip_pipeline; 

      is_word_ff <= is_word_i;
      is_word_ff1 <= is_word_ff;
      is_word_ff2 <= is_word_ff1;
      is_word_ff3 <= is_word_ff2 | skip_pipeline;
    end
  end

  // if mulw instruction then skip additional cycles (if mul instruction not in pipeline or mulw in pipeline)
  // TODO: Can be a issue(1) if order is mul, mulw, then mulw. May skip middle mulw instruction and forward the latest mulw?
  assign skip_pipeline = is_word_i & (~mul_busy_ff2 | is_word_ff2) & (~mul_busy_ff1 | is_word_ff1) & (~mul_busy_ff | is_word_ff);
  assign mul_busy_o = mul_busy_ff | mul_busy_ff1 | mul_busy_ff2;
      // z0_ff <= p0;
      // z1_ff1 <= p1[2*XLEN-HALF-1:0] << HALF;
      // p2_ff <= p2[2*XLEN-HALF-1:0] << HALF;
      // z2_ff <= p3[XLEN-1:0] << (2*HALF);

// should it be XLEN+1 as sign bit would be there?
  // TODO: issue(1) can be avoided by using z0_ff1 (3 cycles for mulw)
  assign final_product = is_word_ff3 ? {{(XLEN*2-31){z0_ff[31]}}, z0_ff[30:0]} : final_product_ff3[2*XLEN-1:0];

  assign result_o = (funct3_ff3 == 3'b000) ? final_product[XLEN-1:0] :
                    (funct3_ff3 == 3'b001) ? final_product[2*XLEN-1:XLEN] :
                    (funct3_ff3 == 3'b010) ? final_product[2*XLEN-1:XLEN] :
                    (funct3_ff3 == 3'b011) ? final_product[2*XLEN-1:XLEN] :
                    '0;

endmodule
