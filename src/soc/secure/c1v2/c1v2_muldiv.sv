// MEM-stage multi-cycle units of the C1 v2 core. All of them take their
// operands from the EX/MEM pipeline register, which is stable while the
// instruction sits in MEM, so no unit has a path from the forwarding
// network.
//
//   c1v2_mul : 2 cycles. Cycle 0: four 17x17 signed partial products
//              (one DSP48 each), registered. Cycle 1: sum -> result.
//   c1v2_div : constant time, 34 cycles for every operand value
//              (SCC-CM-06 holds whether or not cpuctrl.DIT is set).
//   c1v2_pqc : 4 cycles, the C1 Kyber/Dilithium ops re-pipelined.

module c1v2_mul
  import c1v2_pkg::*;
(
    input  logic        clk,
    input  logic        cap_i,    // cycle 0 of the MUL in MEM
    input  mul_fn_e     fn_i,
    input  logic [31:0] a_i,
    input  logic [31:0] b_i,
    output logic [31:0] y_o       // valid in cycle 1
);
  logic a_sgn, b_sgn;
  assign a_sgn = (fn_i == MUL_MULH) || (fn_i == MUL_MULHSU);
  assign b_sgn = (fn_i == MUL_MULH);

  logic signed [16:0] ah, al, bh, bl;
  assign ah = {a_sgn & a_i[31], a_i[31:16]};
  assign al = {1'b0, a_i[15:0]};
  assign bh = {b_sgn & b_i[31], b_i[31:16]};
  assign bl = {1'b0, b_i[15:0]};

  logic signed [33:0] p_ll, p_lh, p_hl, p_hh;
  mul_fn_e fn_q;
  always_ff @(posedge clk)
    if (cap_i) begin
      p_ll <= al * bl;
      p_lh <= al * bh;
      p_hl <= ah * bl;
      p_hh <= ah * bh;
      fn_q <= fn_i;
    end

  logic signed [63:0] full;
  assign full = (64'(p_hh) <<< 32) + ((64'(p_lh) + 64'(p_hl)) <<< 16) + 64'(p_ll);
  assign y_o  = (fn_q == MUL_MUL) ? full[31:0] : full[63:32];
endmodule


module c1v2_div
  import c1v2_pkg::*;
(
    input  logic        clk,
    input  logic        rst_n,
    input  logic        start_i,  // cycle 0 of the DIV in MEM
    input  div_fn_e     fn_i,
    input  logic [31:0] a_i,      // dividend
    input  logic [31:0] b_i,      // divisor
    output logic        done_o,   // result valid (stays until next start)
    output logic [31:0] y_o
);
  logic        sgn;
  assign sgn = (fn_i == DIV_DIV) || (fn_i == DIV_REM);

  logic [5:0]  cnt_q;
  logic        busy_q;
  logic [31:0] quo_q, rem_q, dvs_q;
  logic        neg_q_q, neg_r_q, by0_q, ovf_q, isrem_q;
  logic [31:0] a0_q;

  // one restoring step: shift in the next dividend bit
  logic [32:0] trial;
  assign trial = {rem_q, quo_q[31]} - {1'b0, dvs_q};

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cnt_q <= '0; busy_q <= 1'b0; done_o <= 1'b0; y_o <= '0;
      quo_q <= '0; rem_q <= '0; dvs_q <= '0; a0_q <= '0;
      neg_q_q <= 1'b0; neg_r_q <= 1'b0; by0_q <= 1'b0; ovf_q <= 1'b0; isrem_q <= 1'b0;
    end else if (start_i) begin
      busy_q  <= 1'b1;
      done_o  <= 1'b0;
      cnt_q   <= 6'd0;
      quo_q   <= (sgn && a_i[31]) ? -a_i : a_i;    // |a|, shifted out MSB first
      dvs_q   <= (sgn && b_i[31]) ? -b_i : b_i;
      rem_q   <= '0;
      a0_q    <= a_i;
      neg_q_q <= sgn && (a_i[31] ^ b_i[31]);
      neg_r_q <= sgn && a_i[31];
      by0_q   <= (b_i == 32'h0);
      ovf_q   <= sgn && (a_i == 32'h8000_0000) && (b_i == 32'hFFFF_FFFF);
      isrem_q <= (fn_i == DIV_REM) || (fn_i == DIV_REMU);
    end else if (busy_q) begin
      if (cnt_q != 6'd32) begin
        // 32 iterations, always (no early exit)
        if (!trial[32]) begin
          rem_q <= trial[31:0];
          quo_q <= {quo_q[30:0], 1'b1};
        end else begin
          rem_q <= {rem_q[30:0], quo_q[31]};
          quo_q <= {quo_q[30:0], 1'b0};
        end
        cnt_q <= cnt_q + 6'd1;
      end else begin
        // fix-up cycle: signs and the spec-defined corner cases
        busy_q <= 1'b0;
        done_o <= 1'b1;
        if (by0_q)      y_o <= isrem_q ? a0_q : 32'hFFFF_FFFF;
        else if (ovf_q) y_o <= isrem_q ? 32'h0 : 32'h8000_0000;
        else if (isrem_q) y_o <= neg_r_q ? -rem_q : rem_q;
        else              y_o <= neg_q_q ? -quo_q : quo_q;
      end
    end
  end
endmodule


// c1v2_pqc: the C1 PQC ops (opcode 0x0B), bit-exact with C1's pqc_top /
// montgomery / montgomery_d, re-pipelined into 4 MEM cycles so that no
// cycle chains more than two wide adders:
//   cycle 0  products (Kyber 16x16, Dilithium 32x32)
//   cycle 1  Kyber m (product*QINV mod 2^16, or the Barrett quotient);
//            Dilithium t = product*QINV mod 2^32, reduce32 quotient
//   cycle 2  Kyber m*q; Dilithium t*q (64-bit), reduce32 quotient*q
//   cycle 3  final subtract, result select -> y_o
// inst[28:26]: 111/110 fqmul_k (lo/hi), 011/101 barrett (lo/hi),
// 000/100 butterfly (lo/hi), 001 fqmul_d, 010 redc32_d.
module c1v2_pqc (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        cap_i,     // cycle 0
    input  logic        step_i,    // cycle 1
    input  logic        step2_i,   // cycle 2
    input  logic [2:0]  fn_i,
    input  logic [31:0] a_i,
    input  logic [31:0] b_i,
    output logic [31:0] y_o        // valid in cycle 3
);
  localparam logic [15:0] KYBER_V = 16'd20159;

  logic mont, butterfly, upper, dil, redc32;
  assign mont      = (fn_i == 3'b111) || (fn_i == 3'b110);
  assign butterfly = (fn_i == 3'b000) || (fn_i == 3'b100);
  assign upper     = (fn_i == 3'b110) || (fn_i == 3'b101) || (fn_i == 3'b100);
  assign dil       = (fn_i == 3'b001) || (fn_i == 3'b010);
  assign redc32    = (fn_i == 3'b010);

  logic [15:0] op1, op2;
  assign op1 = upper ? a_i[31:16] : a_i[15:0];
  assign op2 = upper ? b_i[31:16] : b_i[15:0];

  // ---- cycle 0: products
  logic signed [31:0] pk_q;
  logic signed [63:0] pd_q;
  logic [15:0]        op1_q, op2_q;
  logic [31:0]        a_q;
  logic               mont_q, bfly_q, dil_q, redc_q;
  always_ff @(posedge clk)
    if (cap_i) begin
      pk_q   <= $signed(op1) * $signed(mont ? op2 : KYBER_V);
      pd_q   <= $signed(a_i) * $signed(b_i);
      op1_q  <= op1;  op2_q <= op2;  a_q <= a_i;
      mont_q <= mont; bfly_q <= butterfly; dil_q <= dil; redc_q <= redc32;
    end

  // ---- cycle 1: m / t / reduce32 quotient
  logic [15:0] t0, m;
  logic [31:0] pxq, barret_temp, pd_lo, t_qinv;
  logic signed [31:0] r32_t;
  assign t0          = mont_q ? pk_q[15:0] : op1_q;
  assign pxq         = ({16'h0, t0} << 15) + ({16'h0, t0} << 14) + ({16'h0, t0} << 13) +
                       ({16'h0, t0} << 12) + ({16'h0, t0} << 9)  + ({16'h0, t0} << 8) +
                        {16'h0, t0};
  assign barret_temp = pk_q + 32'd33554432;
  assign m           = mont_q ? pxq[15:0] : {{10{barret_temp[31]}}, barret_temp[31:26]};
  assign pd_lo       = pd_q[31:0];
  assign t_qinv      = (pd_lo << 25) + (pd_lo << 24) + (pd_lo << 23) + (pd_lo << 13) + pd_lo;
  assign r32_t       = ($signed(a_q) + 32'sd4194304) >>> 23;

  logic [15:0]        m_q;
  logic [31:0]        tq_q;
  logic signed [31:0] r32t_q;
  always_ff @(posedge clk)
    if (step_i) begin
      m_q    <= m;
      tq_q   <= t_qinv;
      r32t_q <= r32_t;
    end

  // ---- cycle 2: m*q, t*q, quotient*q
  logic [31:0]        mq;
  logic signed [63:0] t_sx, t_q;
  logic signed [31:0] r32_tq;
  assign mq     = ({16'h0, m_q} << 11) + ({16'h0, m_q} << 10) + ({16'h0, m_q} << 8) + {16'h0, m_q};
  assign t_sx   = {{32{tq_q[31]}}, tq_q};
  assign t_q    = (t_sx <<< 23) - (t_sx <<< 13) + t_sx;
  assign r32_tq = (r32t_q <<< 23) - (r32t_q <<< 13) + r32t_q;

  logic [31:0]        mq_q;
  logic signed [63:0] tqq_q;
  logic signed [31:0] r32tq_q;
  always_ff @(posedge clk)
    if (step2_i) begin
      mq_q    <= mq;
      tqq_q   <= t_q;
      r32tq_q <= r32_tq;
    end

  // ---- cycle 3: subtract, select
  logic [31:0] sub_o, k_red;
  logic [15:0] add_o;
  logic signed [63:0] mont_diff;
  logic signed [31:0] r32_res;
  assign sub_o     = (mont_q ? pk_q : {16'h0, op1_q}) - (bfly_q ? {16'h0, op2_q} : mq_q);
  assign add_o     = op1_q + op2_q;
  assign k_red     = bfly_q ? {sub_o[15:0], add_o} :
                     mont_q ? {{16{sub_o[31]}}, sub_o[31:16]} : {{16{sub_o[15]}}, sub_o[15:0]};
  assign mont_diff = pd_q - tqq_q;
  assign r32_res   = $signed(a_q) - r32tq_q;

  assign y_o = !dil_q ? k_red : redc_q ? r32_res : mont_diff[63:32];

  logic unused;
  assign unused = rst_n;
endmodule
