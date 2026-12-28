// c1v2_alu: EX-stage simple ALU (RV32I + Zbkb), one cycle.
//
// Timing: the result groups below are computed in parallel and merged with
// one AND-OR select whose one-hot code depends only on fn_i (a register),
// so the data path is: operands -> one group -> 2 LUT levels. Compares reuse
// the subtractor. The link value (pc + len) is a group too, so EX has no
// extra mux behind the ALU.
module c1v2_alu
  import c1v2_pkg::*;
(
    input  alu_fn_e     fn_i,
    input  logic        link_i,     // jal/jalr: result = l_i
    input  logic [31:0] a_i,
    input  logic [31:0] b_i,
    input  logic [31:0] l_i,
    output logic [31:0] y_o
);
  // ---- group select (from fn only)
  logic g_add, g_slt, g_log, g_sh, g_perm, g_pass, g_link;
  always_comb begin
    g_add = 1'b0; g_slt = 1'b0; g_log = 1'b0; g_sh = 1'b0; g_perm = 1'b0; g_pass = 1'b0;
    g_link = link_i;
    if (!link_i) unique case (fn_i)
      ALU_ADD, ALU_SUB:                                     g_add  = 1'b1;
      ALU_SLT, ALU_SLTU:                                    g_slt  = 1'b1;
      ALU_AND, ALU_OR, ALU_XOR, ALU_ANDN, ALU_ORN, ALU_XNOR: g_log  = 1'b1;
      ALU_SLL, ALU_SRL, ALU_SRA, ALU_ROL, ALU_ROR:          g_sh   = 1'b1;
      ALU_PASSB:                                            g_pass = 1'b1;
      default:                                              g_perm = 1'b1;
    endcase
  end

  // ---- add / sub / compare (one adder)
  logic        sub;
  logic [32:0] sum;
  assign sub = (fn_i != ALU_ADD);
  assign sum = {1'b0, a_i} + {1'b0, sub ? ~b_i : b_i} + {32'h0, sub};
  logic lt, ltu;
  assign ltu = !sum[32];                                       // a < b unsigned: no carry out
  assign lt  = (a_i[31] != b_i[31]) ? a_i[31] : sum[31];
  logic [31:0] y_slt;
  assign y_slt = {31'h0, (fn_i == ALU_SLT) ? lt : ltu};

  // ---- logic
  logic [31:0] bb, y_log;
  assign bb = (fn_i == ALU_ANDN || fn_i == ALU_ORN || fn_i == ALU_XNOR) ? ~b_i : b_i;
  always_comb begin
    unique case (fn_i)
      ALU_AND, ALU_ANDN: y_log = a_i & bb;
      ALU_OR,  ALU_ORN:  y_log = a_i | bb;
      default:           y_log = a_i ^ bb;   // xor / xnor
    endcase
  end

  // ---- shifts / rotates
  logic [4:0]  sh;
  logic [31:0] y_sh;
  assign sh = b_i[4:0];
  always_comb begin
    unique case (fn_i)
      ALU_SLL: y_sh = a_i << sh;
      ALU_SRL: y_sh = a_i >> sh;
      ALU_SRA: y_sh = $signed(a_i) >>> sh;
      ALU_ROL: y_sh = (a_i << sh) | (a_i >> (6'd32 - {1'b0, sh}));
      default: y_sh = (a_i >> sh) | (a_i << (6'd32 - {1'b0, sh}));   // ror
    endcase
  end

  // ---- Zbkb permutes / packs
  logic [31:0] y_perm;
  always_comb begin
    y_perm = '0;
    unique case (fn_i)
      ALU_PACK:  y_perm = {b_i[15:0], a_i[15:0]};
      ALU_PACKH: y_perm = {16'h0, b_i[7:0], a_i[7:0]};
      ALU_REV8:  y_perm = {a_i[7:0], a_i[15:8], a_i[23:16], a_i[31:24]};
      ALU_BREV8: for (int i = 0; i < 4; i++)
                   for (int j = 0; j < 8; j++) y_perm[8*i+j] = a_i[8*i+7-j];
      ALU_ZIP:   for (int i = 0; i < 16; i++) begin
                   y_perm[2*i] = a_i[i]; y_perm[2*i+1] = a_i[i+16];
                 end
      default:   for (int i = 0; i < 16; i++) begin   // unzip
                   y_perm[i] = a_i[2*i]; y_perm[i+16] = a_i[2*i+1];
                 end
    endcase
  end

  assign y_o = ({32{g_add}}  & sum[31:0]) | ({32{g_slt}}  & y_slt) | ({32{g_log}} & y_log) |
               ({32{g_sh}}   & y_sh)      | ({32{g_perm}} & y_perm) |
               ({32{g_pass}} & b_i)       | ({32{g_link}} & l_i);
endmodule
