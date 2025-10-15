module mul_full_result #(parameter XLEN = 32)(
    input  logic             clk,
    input  logic             reset_n,
    input  logic             stall_i,
    input  logic             rs1_sign_i,
    input  logic             rs2_sign_i,
    input  logic [XLEN-1:0]  rs1_i,
    input  logic [XLEN-1:0]  rs2_i,
    output logic [2*XLEN-1:0]  result_o
);

  localparam HALF = XLEN / 2;

  logic [HALF-1:0] a_lo, b_lo;
  logic [HALF-1:0] a_hi, b_hi;

  logic [HALF:0] a_lo_ext, b_lo_ext;
  logic [HALF:0] a_hi_ext, b_hi_ext;

  logic signed [XLEN+1:0] p0, p1, p2, p3;

  logic a_sign, b_sign;

  assign a_lo   = rs1_i[HALF-1:0   ];
  assign a_hi   = rs1_i[XLEN-1:HALF];
  assign b_lo   = rs2_i[HALF-1:0   ];
  assign b_hi   = rs2_i[XLEN-1:HALF];
  assign a_sign = rs1_i[XLEN-1];
  assign b_sign = rs2_i[XLEN-1];

  assign a_lo_ext = {1'b0  , a_lo};
  assign b_lo_ext = {1'b0  , b_lo};
  assign a_hi_ext = {rs1_sign  , a_hi};
  assign b_hi_ext = {rs2_sign  , b_hi};

  // Stage 1: partial multiplications
  assign p0 = $signed(a_lo_ext) * $signed(b_lo_ext);
  assign p1 = $signed(a_lo_ext) * $signed(b_hi_ext);
  assign p2 = $signed(a_hi_ext) * $signed(b_lo_ext);
  assign p3 = $signed(a_hi_ext) * $signed(b_hi_ext);

  // Stage 2: register partials and add
  logic signed [XLEN+1:0] p0_ff, p1_ff, p2_ff, p3_ff;
  logic signed [2*XLEN+1:0] final_product_tmp;

  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
      p0_ff <= 0; p1_ff <= 0; p2_ff <= 0; p3_ff <= 0;
    end else if (!stall_i) begin
      p0_ff <= p0;
      p1_ff <= p1;
      p2_ff <= p2;
      p3_ff <= p3;
    end
  end

      // p0_ff <= p0;
      // p1_ff <= p1[2*XLEN-HALF-1:0] << HALF;
      // p2_ff <= p2[2*XLEN-HALF-1:0] << HALF;
      // p3_ff <= p3[XLEN-1:0] << (2*HALF);
  assign final_product_tmp = {{XLEN{p0_ff[XLEN]}},p0_ff} + {{HALF{p1_ff[XLEN]}} ,p1_ff, {HALF{1'b0}}} + {{HALF{p2_ff[XLEN]}}, p2_ff, {HALF{1'b0}}} + (p3_ff << 2*HALF);
  assign result_o     = final_product_tmp[2*XLEN-1:0];

endmodule