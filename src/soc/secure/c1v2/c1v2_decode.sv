// c1v2_decode: ID-stage decoder. Pure combinational, from the (expanded)
// 32-bit instruction in the IF/ID register to a ctrl_t bundle.
//
// ISA: RV32IMAC, Zicsr, Zifencei, Zbkb, Zbkc, Zbkx, Zknd, Zkne, Zknh, and the
// C1 custom PQC ops (opcode 0x0B, funct3 0, op in inst[28:26]).
// Privilege-dependent checks that need CSR state (CSR permissions, mret/wfi
// in U-mode) are done here with priv_i, except CSR address legality, which
// the CSR file reports in MEM.
module c1v2_decode
  import c1v2_pkg::*;
(
    input  logic [31:0] instr_i,
    input  logic        illegal_c_i,   // reserved compressed encoding
    input  logic        fault_i,       // instruction access fault from fetch
    input  logic [1:0]  priv_i,
    input  logic        tw_i,          // mstatus.TW
    output ctrl_t       c_o,
    output logic [31:0] imm_o,
    output logic        use_rs1_o,     // shallow: opcode only
    output logic        use_rs2_o
);
  logic [4:0] opc;
  logic [2:0] f3;
  logic [6:0] f7;
  logic [11:0] f12;
  assign opc = instr_i[6:2];
  assign f3  = instr_i[14:12];
  assign f7  = instr_i[31:25];
  assign f12 = instr_i[31:20];

  logic [31:0] imm_i, imm_s, imm_b, imm_u, imm_j;
  assign imm_i = {{20{instr_i[31]}}, instr_i[31:20]};
  assign imm_s = {{20{instr_i[31]}}, instr_i[31:25], instr_i[11:7]};
  assign imm_b = {{19{instr_i[31]}}, instr_i[31], instr_i[7], instr_i[30:25], instr_i[11:8], 1'b0};
  assign imm_u = {instr_i[31:12], 12'h0};
  assign imm_j = {{11{instr_i[31]}}, instr_i[31], instr_i[19:12], instr_i[20], instr_i[30:21], 1'b0};

  logic ill;

  always_comb begin
    c_o = '0;
    c_o.rs1 = instr_i[19:15];
    c_o.rs2 = instr_i[24:20];
    c_o.rd  = instr_i[11:7];
    c_o.res = RES_ALU;
    c_o.alu_fn = ALU_ADD;
    c_o.br_fn = br_fn_e'(f3);
    c_o.size = f3[1:0];
    c_o.lunsigned = f3[2];
    c_o.amo_fn = instr_i[31:27];
    c_o.x_fn = X_CLMUL;
    c_o.x_bs = instr_i[31:30];
    c_o.pqc_fn = instr_i[28:26];
    c_o.mul_fn = mul_fn_e'(f3[1:0]);
    c_o.div_fn = div_fn_e'(f3[1:0]);
    c_o.csr_op = csr_op_e'(f3[1:0]);
    c_o.csr_imm = f3[2];
    c_o.csr_addr = f12;
    imm_o = imm_i;
    ill = 1'b0;

    if (instr_i[1:0] != 2'b11) ill = 1'b1;
    else unique case (opc)
      OP_LUI: begin
        c_o.rd_we = 1'b1; c_o.alu_fn = ALU_PASSB; c_o.op2_imm = 1'b1; imm_o = imm_u;
      end
      OP_AUIPC: begin
        c_o.rd_we = 1'b1; c_o.op1_pc = 1'b1; c_o.op2_imm = 1'b1; imm_o = imm_u;
      end
      OP_JAL: begin
        c_o.rd_we = 1'b1; c_o.jal = 1'b1; c_o.res = RES_LINK; imm_o = imm_j;
      end
      OP_JALR: begin
        c_o.rd_we = 1'b1; c_o.jalr = 1'b1; c_o.res = RES_LINK; c_o.use_rs1 = 1'b1;
        ill = (f3 != 3'b000);
      end
      OP_BRANCH: begin
        c_o.branch = 1'b1; c_o.use_rs1 = 1'b1; c_o.use_rs2 = 1'b1; imm_o = imm_b;
        ill = (f3 == 3'b010) || (f3 == 3'b011);
      end
      OP_LOAD: begin
        c_o.load = 1'b1; c_o.rd_we = 1'b1; c_o.res = RES_LOAD; c_o.use_rs1 = 1'b1;
        ill = (f3 == 3'b011) || (f3 == 3'b110) || (f3 == 3'b111);
      end
      OP_STORE: begin
        c_o.store = 1'b1; c_o.use_rs1 = 1'b1; c_o.use_rs2 = 1'b1; imm_o = imm_s;
        ill = (f3[2] || f3[1:0] == 2'b11);
      end
      OP_OPIMM: begin
        c_o.rd_we = 1'b1; c_o.use_rs1 = 1'b1; c_o.op2_imm = 1'b1;
        unique case (f3)
          3'b000: c_o.alu_fn = ALU_ADD;
          3'b010: c_o.alu_fn = ALU_SLT;
          3'b011: c_o.alu_fn = ALU_SLTU;
          3'b100: c_o.alu_fn = ALU_XOR;
          3'b110: c_o.alu_fn = ALU_OR;
          3'b111: c_o.alu_fn = ALU_AND;
          3'b001: begin
            if (f7 == 7'b0000000) c_o.alu_fn = ALU_SLL;
            else if (f12 == 12'h08F) c_o.alu_fn = ALU_ZIP;
            else if (f12[11:2] == 10'b0001000000) begin  // sha256 sig0/sig1/sum0/sum1
              c_o.res = RES_X;
              unique case (f12[1:0])
                2'b00: c_o.x_fn = X_SHA256SUM0;
                2'b01: c_o.x_fn = X_SHA256SUM1;
                2'b10: c_o.x_fn = X_SHA256SIG0;
                default: c_o.x_fn = X_SHA256SIG1;
              endcase
            end else ill = 1'b1;
          end
          default: begin  // 3'b101
            if (f7 == 7'b0000000) c_o.alu_fn = ALU_SRL;
            else if (f7 == 7'b0100000) c_o.alu_fn = ALU_SRA;
            else if (f7 == 7'b0110000) c_o.alu_fn = ALU_ROR;      // rori
            else if (f12 == 12'h698) c_o.alu_fn = ALU_REV8;
            else if (f12 == 12'h687) c_o.alu_fn = ALU_BREV8;
            else if (f12 == 12'h08F) c_o.alu_fn = ALU_UNZIP;
            else ill = 1'b1;
          end
        endcase
      end
      OP_OP: begin
        c_o.rd_we = 1'b1; c_o.use_rs1 = 1'b1; c_o.use_rs2 = 1'b1;
        unique casez ({f7, f3})
          {7'b0000000, 3'b000}: c_o.alu_fn = ALU_ADD;
          {7'b0100000, 3'b000}: c_o.alu_fn = ALU_SUB;
          {7'b0000000, 3'b001}: c_o.alu_fn = ALU_SLL;
          {7'b0000000, 3'b010}: c_o.alu_fn = ALU_SLT;
          {7'b0000000, 3'b011}: c_o.alu_fn = ALU_SLTU;
          {7'b0000000, 3'b100}: c_o.alu_fn = ALU_XOR;
          {7'b0000000, 3'b101}: c_o.alu_fn = ALU_SRL;
          {7'b0100000, 3'b101}: c_o.alu_fn = ALU_SRA;
          {7'b0000000, 3'b110}: c_o.alu_fn = ALU_OR;
          {7'b0000000, 3'b111}: c_o.alu_fn = ALU_AND;
          // Zbkb
          {7'b0100000, 3'b111}: c_o.alu_fn = ALU_ANDN;
          {7'b0100000, 3'b110}: c_o.alu_fn = ALU_ORN;
          {7'b0100000, 3'b100}: c_o.alu_fn = ALU_XNOR;
          {7'b0110000, 3'b001}: c_o.alu_fn = ALU_ROL;
          {7'b0110000, 3'b101}: c_o.alu_fn = ALU_ROR;
          {7'b0000100, 3'b100}: c_o.alu_fn = ALU_PACK;
          {7'b0000100, 3'b111}: c_o.alu_fn = ALU_PACKH;
          // Zbkc / Zbkx
          {7'b0000101, 3'b001}: begin c_o.res = RES_X; c_o.x_fn = X_CLMUL;  end
          {7'b0000101, 3'b011}: begin c_o.res = RES_X; c_o.x_fn = X_CLMULH; end
          {7'b0010100, 3'b010}: begin c_o.res = RES_X; c_o.x_fn = X_XPERM4; end
          {7'b0010100, 3'b100}: begin c_o.res = RES_X; c_o.x_fn = X_XPERM8; end
          // Zknh SHA-512 (RV32)
          {7'b0101000, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_SHA512SUM0R; end
          {7'b0101001, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_SHA512SUM1R; end
          {7'b0101010, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_SHA512SIG0L; end
          {7'b0101011, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_SHA512SIG1L; end
          {7'b0101110, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_SHA512SIG0H; end
          {7'b0101111, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_SHA512SIG1H; end
          // Zkne / Zknd: {bs, 1 0 0 x x 1}
          {7'b??10001, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_AES32ESI;  end
          {7'b??10011, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_AES32ESMI; end
          {7'b??10101, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_AES32DSI;  end
          {7'b??10111, 3'b000}: begin c_o.res = RES_X; c_o.x_fn = X_AES32DSMI; end
          // M
          {7'b0000001, 3'b0??}: c_o.res = RES_MUL;
          {7'b0000001, 3'b1??}: c_o.res = RES_DIV;
          default: ill = 1'b1;
        endcase
      end
      OP_CUST0: begin  // C1 PQC ops: R-type, funct3 0, inst[31:29] 0
        c_o.rd_we = 1'b1; c_o.use_rs1 = 1'b1; c_o.use_rs2 = 1'b1;
        c_o.res = RES_X; c_o.x_fn = X_PQC;
        ill = (f3 != 3'b000) || (f7[6:4] != 3'b000);
      end
      OP_AMO: begin
        c_o.amo = 1'b1; c_o.rd_we = 1'b1; c_o.res = RES_AMO; c_o.size = 2'b10;
        c_o.use_rs1 = 1'b1; c_o.use_rs2 = (instr_i[31:27] != AMO_LR);
        imm_o = '0;
        unique case (instr_i[31:27])
          AMO_LR:   ill = (instr_i[24:20] != 5'd0) || (f3 != 3'b010);
          AMO_SC, AMO_SWAP, AMO_ADD, AMO_XOR, AMO_AND, AMO_OR,
          AMO_MIN, AMO_MAX, AMO_MINU, AMO_MAXU: ill = (f3 != 3'b010);
          default:  ill = 1'b1;
        endcase
      end
      OP_MISC: begin
        if (f3 == 3'b000) ;                       // fence (nop: in-order, no caches)
        else if (f3 == 3'b001) c_o.fence_i = 1'b1;
        else ill = 1'b1;
      end
      OP_SYSTEM: begin
        if (f3 == 3'b000) begin
          if (instr_i[19:7] != 13'h0) ill = 1'b1;
          else unique case (f12)
            12'h000: c_o.ecall  = 1'b1;
            12'h001: c_o.ebreak = 1'b1;
            12'h302: begin c_o.mret  = 1'b1; ill = (priv_i != PRIV_M); end
            12'h702: begin c_o.mnret = 1'b1; ill = (priv_i != PRIV_M); end  // Smrnmi
            12'h105: begin c_o.wfi  = 1'b1; ill = (priv_i != PRIV_M) && tw_i; end
            default: ill = 1'b1;
          endcase
        end else if (f3 == 3'b100) begin
          ill = 1'b1;
        end else begin
          c_o.csr = 1'b1; c_o.rd_we = 1'b1; c_o.res = RES_CSR;
          c_o.use_rs1 = !f3[2];
          // csrrw/csrrwi always write; csrrs/csrrc write only if rs1/zimm != 0.
          // csrrw/csrrwi with rd = x0 do not read (no read side effects).
          c_o.csr_wr = (f3[1:0] == 2'b01) || (instr_i[19:15] != 5'd0);
          c_o.csr_rd = (f3[1:0] != 2'b01) || (instr_i[11:7] != 5'd0);
          imm_o = {27'h0, instr_i[19:15]};  // zimm
        end
      end
      default: ill = 1'b1;
    endcase

    // Exceptions, in priority order. Timing: only the side-effect flags are
    // cleared; rs1/rs2, use_rs*, op1_pc, op2_imm and the immediate do not
    // depend on the (deep) legality decode, because ID logic (regfile
    // address, bypass select, hazard check, operand fold) uses them. An
    // excepting instruction can at worst cause a spurious one-cycle stall.
    if (fault_i || ill || illegal_c_i || c_o.ecall || c_o.ebreak) begin
      c_o.exc       = 1'b1;
      c_o.exc_cause = fault_i ? EXC_IACCESS : (ill || illegal_c_i) ? EXC_ILLEGAL :
                      c_o.ecall ? ((priv_i == PRIV_M) ? EXC_ECALL_M : EXC_ECALL_U) : EXC_BREAK;
      c_o.rd_we = 1'b0; c_o.res = RES_ALU;
      c_o.load = 1'b0; c_o.store = 1'b0; c_o.amo = 1'b0;
      c_o.csr = 1'b0; c_o.csr_wr = 1'b0; c_o.csr_rd = 1'b0;
      c_o.branch = 1'b0; c_o.jal = 1'b0; c_o.jalr = 1'b0;
      c_o.mret = 1'b0; c_o.mnret = 1'b0; c_o.wfi = 1'b0; c_o.fence_i = 1'b0;
    end
  end

  // Register use, from the opcode only (shallow; see above). rs1/rs2 are the
  // raw instruction fields.
  always_comb begin
    logic is_sys_csr;
    is_sys_csr = (opc == OP_SYSTEM) && (f3[1:0] != 2'b00);
    use_rs1_o = (instr_i[1:0] == 2'b11) &&
                ((opc == OP_JALR) || (opc == OP_BRANCH) || (opc == OP_LOAD) ||
                 (opc == OP_STORE) || (opc == OP_OPIMM) || (opc == OP_OP) ||
                 (opc == OP_CUST0) || (opc == OP_AMO) || (is_sys_csr && !f3[2]));
    use_rs2_o = (instr_i[1:0] == 2'b11) &&
                ((opc == OP_BRANCH) || (opc == OP_STORE) || (opc == OP_OP) ||
                 (opc == OP_CUST0) || (opc == OP_AMO && instr_i[31:27] != AMO_LR));
  end
endmodule
