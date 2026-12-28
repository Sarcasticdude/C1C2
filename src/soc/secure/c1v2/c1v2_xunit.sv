// c1v2_xunit: single-cycle MEM-stage crypto ops, computed from the
// registered EX/MEM operands (Zbkc, Zbkx, Zkne, Zknd, Zknh).
// Leaf datapaths (aes_unit, clmul, xperm4/8) are the C1 ones, unchanged.
module c1v2_xunit
  import c1v2_pkg::*;
(
    input  x_fn_e       fn_i,
    input  logic [1:0]  bs_i,
    input  logic [31:0] a_i,
    input  logic [31:0] b_i,
    output logic [31:0] y_o
);
  logic [63:0] clmul_y;
  logic [31:0] xp4_y, xp8_y, aes_y;
  logic        aes_enc, aes_mix;

  c1_clmul  u_clmul (.rs1(a_i), .rs2(b_i), .rd(clmul_y));
  c1_xperm4 u_xp4   (.rs1(a_i), .rs2(b_i), .rd(xp4_y));
  c1_xperm8 u_xp8   (.rs1(a_i), .rs2(b_i), .rd(xp8_y));

  assign aes_enc = (fn_i == X_AES32ESI) || (fn_i == X_AES32ESMI);
  assign aes_mix = (fn_i == X_AES32ESMI) || (fn_i == X_AES32DSMI);
  c1_aes_unit u_aes (.rs1(a_i), .rs2(b_i), .bs(bs_i), .en_dec(aes_enc), .use_mixcolumn(aes_mix),
                  .rd(aes_y));

  function automatic logic [31:0] ror(input logic [31:0] x, input int n);
    return (x >> n) | (x << (32 - n));
  endfunction

  always_comb begin
    unique case (fn_i)
      X_CLMUL:       y_o = clmul_y[31:0];
      X_CLMULH:      y_o = clmul_y[63:32];
      X_XPERM4:      y_o = xp4_y;
      X_XPERM8:      y_o = xp8_y;
      X_AES32ESI, X_AES32ESMI, X_AES32DSI, X_AES32DSMI: y_o = aes_y;
      X_SHA256SIG0:  y_o = ror(a_i, 7)  ^ ror(a_i, 18) ^ (a_i >> 3);
      X_SHA256SIG1:  y_o = ror(a_i, 17) ^ ror(a_i, 19) ^ (a_i >> 10);
      X_SHA256SUM0:  y_o = ror(a_i, 2)  ^ ror(a_i, 13) ^ ror(a_i, 22);
      X_SHA256SUM1:  y_o = ror(a_i, 6)  ^ ror(a_i, 11) ^ ror(a_i, 25);
      X_SHA512SIG0H: y_o = (a_i >> 1) ^ (a_i >> 7) ^ (a_i >> 8) ^ (b_i << 31) ^ (b_i << 24);
      X_SHA512SIG0L: y_o = (a_i >> 1) ^ (a_i >> 7) ^ (a_i >> 8) ^ (b_i << 31) ^ (b_i << 25) ^
                           (b_i << 24);
      X_SHA512SIG1H: y_o = (a_i << 3) ^ (a_i >> 6) ^ (a_i >> 19) ^ (b_i >> 29) ^ (b_i << 13);
      X_SHA512SIG1L: y_o = (a_i << 3) ^ (a_i >> 6) ^ (a_i >> 19) ^ (b_i >> 29) ^ (b_i << 26) ^
                           (b_i << 13);
      X_SHA512SUM0R: y_o = (a_i << 25) ^ (a_i << 30) ^ (a_i >> 28) ^ (b_i >> 7) ^ (b_i >> 2) ^
                           (b_i << 4);
      X_SHA512SUM1R: y_o = (a_i << 23) ^ (a_i >> 14) ^ (a_i >> 18) ^ (b_i >> 9) ^ (b_i << 18) ^
                           (b_i << 14);
      default:       y_o = 32'h0;
    endcase
  end
endmodule
