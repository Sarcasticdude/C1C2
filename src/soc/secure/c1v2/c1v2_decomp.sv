// c1v2_decomp: RV32C -> RV32 expansion (no F/D, no Zcb).
// Reserved encodings, F/D loads/stores and RV64-only forms set illegal_o.
// HINT encodings (e.g. c.addi x0, c.li x0, c.slli x0) are legal and expand
// to their architectural no-op form.
module c1v2_decomp (
    input  logic [15:0] c_i,
    output logic [31:0] i_o,
    output logic        illegal_o
);
  localparam logic [6:0] OPC_LOAD = 7'h03, OPC_OPIMM = 7'h13, OPC_STORE = 7'h23,
                         OPC_OP = 7'h33, OPC_LUI = 7'h37, OPC_BRANCH = 7'h63,
                         OPC_JALR = 7'h67, OPC_JAL = 7'h6F, OPC_SYSTEM = 7'h73;

  logic [4:0] rdp, rs1p, rs2p;  // x8..x15
  logic [4:0] rd, rs2;
  logic [11:0] imm6;            // sign-extended 6-bit immediate {inst[12], inst[6:2]}
  logic [11:0] jimm_unused;
  logic [20:0] joff;            // c.j / c.jal offset, bit 0 = 0
  logic [12:0] boff;            // c.beqz / c.bnez offset, bit 0 = 0

  assign rdp  = {2'b01, c_i[4:2]};
  assign rs1p = {2'b01, c_i[9:7]};
  assign rs2p = {2'b01, c_i[4:2]};
  assign rd   = c_i[11:7];
  assign rs2  = c_i[6:2];
  assign imm6 = {{6{c_i[12]}}, c_i[12], c_i[6:2]};
  assign joff = {{9{c_i[12]}}, c_i[12], c_i[8], c_i[10:9], c_i[6], c_i[7], c_i[2], c_i[11],
                 c_i[5:3], 1'b0};
  assign boff = {{4{c_i[12]}}, c_i[12], c_i[6:5], c_i[2], c_i[11:10], c_i[4:3], 1'b0};
  assign jimm_unused = '0;

  function automatic logic [31:0] jal_enc(input logic [4:0] r, input logic [20:0] o);
    return {o[20], o[10:1], o[11], o[19:12], r, OPC_JAL};
  endfunction
  function automatic logic [31:0] br_enc(input logic [2:0] f3, input logic [4:0] s1,
                                         input logic [12:0] o);
    return {o[12], o[10:5], 5'd0, s1, f3, o[4:1], o[11], OPC_BRANCH};
  endfunction

  always_comb begin
    i_o = 32'h0000_0013;  // nop
    illegal_o = 1'b0;
    unique case (c_i[1:0])
      // ---------------------------------------------------------- quadrant 0
      2'b00: begin
        unique case (c_i[15:13])
          3'b000: begin  // c.addi4spn
            i_o = {2'b0, c_i[10:7], c_i[12:11], c_i[5], c_i[6], 2'b00, 5'd2, 3'b000, rdp,
                   OPC_OPIMM};
            illegal_o = (c_i[12:5] == 8'h0);
          end
          3'b010:  // c.lw
            i_o = {5'b0, c_i[5], c_i[12:10], c_i[6], 2'b00, rs1p, 3'b010, rdp, OPC_LOAD};
          3'b110:  // c.sw
            i_o = {5'b0, c_i[5], c_i[12], rs2p, rs1p, 3'b010, c_i[11:10], c_i[6], 2'b00,
                   OPC_STORE};
          default: illegal_o = 1'b1;  // c.fld/c.flw/c.fsd/c.fsw, reserved
        endcase
      end
      // ---------------------------------------------------------- quadrant 1
      2'b01: begin
        unique case (c_i[15:13])
          3'b000: i_o = {imm6, rd, 3'b000, rd, OPC_OPIMM};      // c.addi / c.nop
          3'b001: i_o = jal_enc(5'd1, joff);                     // c.jal
          3'b010: i_o = {imm6, 5'd0, 3'b000, rd, OPC_OPIMM};    // c.li
          3'b011: begin
            if (rd == 5'd2) begin  // c.addi16sp
              i_o = {{3{c_i[12]}}, c_i[4:3], c_i[5], c_i[2], c_i[6], 4'b0000, 5'd2, 3'b000,
                     5'd2, OPC_OPIMM};
              illegal_o = ({c_i[12], c_i[6:2]} == 6'h0);
            end else begin         // c.lui
              i_o = {{15{c_i[12]}}, c_i[6:2], rd, OPC_LUI};
              illegal_o = ({c_i[12], c_i[6:2]} == 6'h0);
            end
          end
          3'b100: begin
            unique case (c_i[11:10])
              2'b00: begin  // c.srli
                i_o = {7'b0000000, c_i[6:2], rs1p, 3'b101, rs1p, OPC_OPIMM};
                illegal_o = c_i[12];
              end
              2'b01: begin  // c.srai
                i_o = {7'b0100000, c_i[6:2], rs1p, 3'b101, rs1p, OPC_OPIMM};
                illegal_o = c_i[12];
              end
              2'b10: i_o = {imm6, rs1p, 3'b111, rs1p, OPC_OPIMM};  // c.andi
              2'b11: begin
                unique case ({c_i[12], c_i[6:5]})
                  3'b000: i_o = {7'b0100000, rs2p, rs1p, 3'b000, rs1p, OPC_OP};  // c.sub
                  3'b001: i_o = {7'b0000000, rs2p, rs1p, 3'b100, rs1p, OPC_OP};  // c.xor
                  3'b010: i_o = {7'b0000000, rs2p, rs1p, 3'b110, rs1p, OPC_OP};  // c.or
                  3'b011: i_o = {7'b0000000, rs2p, rs1p, 3'b111, rs1p, OPC_OP};  // c.and
                  default: illegal_o = 1'b1;  // c.subw/c.addw (RV64), reserved
                endcase
              end
            endcase
          end
          3'b101: i_o = jal_enc(5'd0, joff);                     // c.j
          3'b110: i_o = br_enc(3'b000, rs1p, boff);              // c.beqz
          3'b111: i_o = br_enc(3'b001, rs1p, boff);              // c.bnez
        endcase
      end
      // ---------------------------------------------------------- quadrant 2
      2'b10: begin
        unique case (c_i[15:13])
          3'b000: begin  // c.slli
            i_o = {7'b0000000, c_i[6:2], rd, 3'b001, rd, OPC_OPIMM};
            illegal_o = c_i[12];
          end
          3'b010: begin  // c.lwsp
            i_o = {4'b0, c_i[3:2], c_i[12], c_i[6:4], 2'b00, 5'd2, 3'b010, rd, OPC_LOAD};
            illegal_o = (rd == 5'd0);
          end
          3'b100: begin
            if (!c_i[12]) begin
              if (rs2 == 5'd0) begin  // c.jr
                i_o = {12'h0, rd, 3'b000, 5'd0, OPC_JALR};
                illegal_o = (rd == 5'd0);
              end else begin          // c.mv
                i_o = {7'b0, rs2, 5'd0, 3'b000, rd, OPC_OP};
              end
            end else begin
              if (rs2 == 5'd0) begin
                if (rd == 5'd0) i_o = 32'h0010_0073;                    // c.ebreak
                else            i_o = {12'h0, rd, 3'b000, 5'd1, OPC_JALR}; // c.jalr
              end else begin  // c.add
                i_o = {7'b0, rs2, rd, 3'b000, rd, OPC_OP};
              end
            end
          end
          3'b110:  // c.swsp
            i_o = {4'b0, c_i[8:7], c_i[12], rs2, 5'd2, 3'b010, c_i[11:9], 2'b00, OPC_STORE};
          default: illegal_o = 1'b1;  // c.fldsp/c.flwsp/c.fsdsp/c.fswsp
        endcase
      end
      default: illegal_o = 1'b1;  // not compressed: never selected by the caller
    endcase
  end
endmodule
