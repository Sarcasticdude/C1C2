module mul_unit #(parameter XLEN = 32)(
    input  logic             clk,
    input logic              is_word_i,
    input  logic             reset_n,
    input  logic             stall_i,
    input  logic [2:0]       funct3_i,    // 000: MUL, 001: MULH, 010: MULHSU, 011: MULHU
    input  logic [XLEN-1:0]  rs1_i,
    input  logic [XLEN-1:0]  rs2_i,
    output logic [XLEN-1:0]  result_o
);

  localparam HALF = XLEN / 2;

// 32 bit wide
  logic [HALF-1:0] a_lo, b_lo;
  logic [HALF-1:0] a_hi, b_hi;

// 33 bit wide
  logic [HALF:0] a_lo_ext, b_lo_ext;
  logic [HALF:0] a_hi_ext, b_hi_ext;

// 66 bit wide
  logic signed [XLEN+1:0] p0_ff, p1_ff, p2_ff, p3_ff;

  logic a_sign, b_sign;

  assign a_lo   = rs1_i[HALF-1:0   ];
  assign a_hi   = rs1_i[XLEN-1:HALF];
  assign b_lo   = rs2_i[HALF-1:0   ];
  assign b_hi   = rs2_i[XLEN-1:HALF];
  assign a_sign = rs1_i[XLEN-1];
  assign b_sign = rs2_i[XLEN-1];

  // Karatsuba Algorithm (not implemented rn)

  // Z0 = a_lo * b_lo;
  // Z1 = (a_lo - a_hi) * (b_lo - b_hi);
  // Z2 = a_hi * b_hi;

  // a * b = [Z0 << 2*WIDTH] + [(Z1 + Z2 + Z0) << WIDTH] + Z0;

  // Stage 1-2: partial multiplications (2 CYCLES) i_stage => ff_stage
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

  mul_full_result #(32) mul_inst_p0 ( 
    .rs1_sign(a_lo_ext[32]), .rs1_i(a_lo_ext[31:0]),
    .rs2_sign(b_lo_ext[32]), .rs2_i(b_lo_ext[31:0]),
    .result_o(p0_ff), .*
  );

  mul_full_result #(32) mul_inst_p1 ( 
    .rs1_sign(a_lo_ext[32]), .rs1_i(a_lo_ext[31:0]),
    .rs2_sign(b_lo_ext[32]), .rs2_i(b_hi_ext[31:0]),
    .result_o(p1_ff), .*
  );   

  mul_full_result #(32) mul_inst_p2 ( 
    .rs1_sign(a_lo_ext[32]), .rs1_i(a_hi_ext[31:0]),
    .rs2_sign(b_lo_ext[32]), .rs2_i(b_lo_ext[31:0]),
    .result_o(p2_ff), .*
  );   

  mul_full_result #(32) mul_inst_p3 ( 
    .rs1_sign(a_lo_ext[32]), .rs1_i(a_hi_ext[31:0]),
    .rs2_sign(b_lo_ext[32]), .rs2_i(b_hi_ext[31:0]),
    .result_o(p3_ff), .*
  );

  // Stage 2: register partials and add ff2_stage
  logic is_word_ff;
  logic signed [2:0] funct3_ff;
  logic signed [XLEN+1:0] p0_ff1, p1_ff1, p2_ff1, p3_ff1;       // 66 bits
  logic signed [2*XLEN-1:0] final_product;                  // 128 bits
  logic signed [2*XLEN+1:0] final_product_tmp;              // 130 bits

  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      funct3_ff <= 3'b000;
      funct3_ff1 <= 3'b000;

      is_word_ff <= 1'b0;
      is_word_ff1 <= 1'b0;
      p0_ff1 <= 0; p1_ff1 <= 0; p2_ff1 <= 0; p3_ff1 <= 0;
    end else if (!stall_i) begin
      funct3_ff <= funct3_i;
      funct3_ff1 <= funct3_ff;

      is_word_ff <= is_word_i;
      is_word_ff1 <= is_word_i;
      p0_ff1 <= p0_ff;
      p1_ff1 <= p1_ff;
      p2_ff1 <= p2_ff;
      p3_ff1 <= p3_ff;
    end
  end

      // p0_ff <= p0;
      // p1_ff <= p1[2*XLEN-HALF-1:0] << HALF;
      // p2_ff <= p2[2*XLEN-HALF-1:0] << HALF;
      // p3_ff <= p3[XLEN-1:0] << (2*HALF);

// should it be XLEN+1 as sign bit would be there?

  assign final_product_tmp = {{XLEN{p0_ff[XLEN]}},p0_ff} + {{HALF{p1_ff[XLEN]}} ,p1_ff, {HALF{1'b0}}} + {{HALF{p2_ff[XLEN]}}, p2_ff, {HALF{1'b0}}} + (p3_ff << 2*HALF);
  assign final_product     = is_word_ff1 ? {{(XLEN-31){p0_ff[31]}}, p0_ff[30:0]} : final_product_tmp[2*XLEN-1:0];

  
  assign result_o = (funct3_ff1 == 3'b000) ? final_product[XLEN-1:0] :
                    (funct3_ff1 == 3'b001) ? final_product[2*XLEN-1:XLEN] :
                    (funct3_ff1 == 3'b010) ? final_product[2*XLEN-1:XLEN] :
                    (funct3_ff1 == 3'b011) ? final_product[2*XLEN-1:XLEN] :
                    '0;

endmodule
